#!/system/bin/sh
ui_print "- Installing petalOS SystemUI development override"
ui_print "- Targets: SystemUI, Hub, launcher and SurfaceFlinger only if shipped"

if [ "$ARCH" != "arm64" ]; then
  abort "! This module is intended for arm64 petalOS builds"
fi

set_perm_recursive "$MODPATH/system/system_ext/priv-app/SystemUI" 0 0 0755 0644
[ -f "$MODPATH/system/bin/surfaceflinger" ] && set_perm "$MODPATH/system/bin/surfaceflinger" 0 0 0755 u:object_r:surfaceflinger_exec:s0
[ -d "$MODPATH/system/system_ext/priv-app/PetalHub" ] && set_perm_recursive "$MODPATH/system/system_ext/priv-app/PetalHub" 0 0 0755 0644
if [ -d "$MODPATH/system/system_ext/priv-app/Launcher3QuickStep" ]; then
    set_perm_recursive "$MODPATH/system/system_ext/priv-app/Launcher3QuickStep" 0 0 0755 0644
fi
