// Sends RAW data (string or hex sequences) directly to the printer

// Example taken from:
// https://learn.microsoft.com/windows/win32/printdocs/sending-data-directly-to-a-printer

import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:win32/win32.dart';

class RawPrinter {
  RawPrinter(this.printerName, this.alloc);
  final String printerName;
  final Arena alloc;

  void printEscPosWin32(List<int> data) {
    final hPrinter = calloc<Pointer>();
    final docInfo = calloc<DOC_INFO_1>();
    final printerNamePtr = printerName.toPcwstr(allocator: calloc);
    final docNamePtr = 'ESC/POS Print Job'.toPwstr(allocator: calloc);

    docInfo.ref.pDocName = docNamePtr;
    docInfo.ref.pOutputFile = PWSTR(nullptr);
    docInfo.ref.pDatatype = PWSTR(nullptr);

    if (OpenPrinter(printerNamePtr, hPrinter, null).value) {
      final printerHandle = PRINTER_HANDLE(hPrinter.value);

      if (StartDocPrinter(printerHandle, 1, docInfo) != 0) {
        StartPagePrinter(printerHandle);

        final buffer = calloc<Uint8>(data.length);
        buffer.asTypedList(data.length).setAll(0, data);
        final bytesWritten = calloc<DWORD>();

        WritePrinter(printerHandle, buffer, data.length, bytesWritten);

        EndPagePrinter(printerHandle);
        EndDocPrinter(printerHandle);

        calloc
          ..free(buffer)
          ..free(bytesWritten);
      }

      ClosePrinter(printerHandle);
    }

    calloc
      ..free(printerNamePtr)
      ..free(docNamePtr)
      ..free(hPrinter)
      ..free(docInfo);
  }
}
