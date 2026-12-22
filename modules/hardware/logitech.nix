{ ... }:

{
  hardware.logitech.wireless.enable = true;

  services.logiops = {
    enable = true;
    config.devices = [
      {
        name = "LIFT VERTICAL ERGONOMIC MOUSE";

        hiresscroll = {
          hires = true;
          invert = false;
          target = false;
        };

        buttons = [
          {
            cid = 83; # 0x0053
            action = { type = "Keypress"; keys = [ "BTN_SIDE" ]; };
          }
          {
            cid = 86; # 0x0056
            action = { type = "Keypress"; keys = [ "BTN_EXTRA" ]; };
          }
        ];
      }
    ];
  };

  environment.etc."libinput/local-overrides.quirks".text = ''
    [Logitech Lift disable horizontal scroll]
    MatchVendor=0x046D
    MatchUdevType=mouse
    AttrEventCode=-REL_HWHEEL;-REL_HWHEEL_HI_RES;
  '';
}
