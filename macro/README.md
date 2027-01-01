# Tool change macro (FluidNC, ER11)

1. Edit the positions at the top of `M6_macro.g` (the current variables are set for my machine), or use the editor on the
   [project page](https://engineering.cbfpv.com/openchange#macro).
2. Upload it to the controller as `/.macros/M6_macro.g`.
3. Add these lines to your FluidNC config:

```yaml
# inside your spindle section
  m6_macro: "$LocalFS/Run=/.macros/M6_macro.g"

probe:
  pin: gpio.14:pu   # pin 14 is for my probe; the pin you set depends on your board and probe
  check_mode_start: true
```

The spindle must be able to run in reverse (M4), and you need a tool setter wired to the probe input.

**Check every position for your machine, do the first run slowly with nothing in the way, and keep your hand on
the emergency stop.**

ER20: the macro hasn't been adapted to ER20 yet. It's coming once test parts arrive.
