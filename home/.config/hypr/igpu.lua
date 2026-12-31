-- When ~/.config/uwsm/env.d/20-igpu-display has put the desktop on the Intel
-- GPU, keep apps on Intel too, even if the firmware still calls the RTX 3060
-- the boot GPU (Omarchy's nvidia.lua goes by that).
if os.getenv("DESKTOP_ON_IGPU") == "1" then
  hl.env("LIBVA_DRIVER_NAME", "iHD")
  hl.env("__GLX_VENDOR_LIBRARY_NAME", "mesa")
end
