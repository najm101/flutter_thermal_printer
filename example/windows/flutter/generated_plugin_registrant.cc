//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <universal_ble/universal_ble_plugin_c_api.h>
#include <flutter_thermal_printer/flutter_thermal_printer_plugin_c_api.h>

void RegisterPlugins(flutter::PluginRegistry* registry) {
  UniversalBlePluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("UniversalBlePluginCApi"));
  FlutterThermalPrinterPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("FlutterThermalPrinterPluginCApi"));
}
