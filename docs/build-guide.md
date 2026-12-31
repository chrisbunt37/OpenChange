# OpenChange ER11 build guide (first draft)

This is an early draft for the ER11 rack. Part numbers match the exploded view and the parts list.

## Tools needed

- A 3D printer
- A CNC machine to cut the aluminum plates
- A screwdriver
- Hex keys for the M2 and M3 screws

## Parts

- Gather everything on the parts list for your size, 4-tool or 6-tool.
- You also need a FluidNC controller, a spindle that can run in reverse, a tool setter wired to the probe input,
  and M6 screws to mount the rack.

## Printing

- Print the housing (1), platforms (4) and retaining plates (6).
- PETG with 4 walls and 40% infill is a reasonable starting point.
- Clear any strings from the ball seats and screw holes. The platforms must slide freely.

## Machining

- Cut the top plate (2) and base plate (3) from aluminum, about 3.2 mm (1/8 in) thick.
- Deburr every edge, especially the pocket openings in the top plate.
- Countersink the screw holes so the screw heads sit flush.

## Assembly

1. Press an M2 nut (11) into the underside of each platform (4), three per platform.
2. Set an aluminum ring (5) in each platform and six steel balls (7) in their seats.
3. Cover with a retaining plate (6) and fasten it with three M2 x 10 screws (10). Each ball should move freely.
4. Fix the standoffs (9) to the base plate (3) from underneath with M3 x 10 countersunk screws (13), four per pocket.
5. Set the housing (1) on the base plate, around the standoffs.
6. Put a spring (8) on each standoff.
7. Lower a platform onto each set of four springs.
8. Put the top plate (2) on and fasten it into the standoffs with M3 x 8 countersunk screws (12).
9. Press each platform down by hand. It should move smoothly and spring back up.

## Mounting

- Bolt the rack to the machine bed through the base plate with M6 screws.
- Put the row of pockets along X or Y, somewhere the spindle can reach every pocket, with room to lift above the tools.
- Square it with a dial indicator along the housing before tightening. The editor on the project page can also
  correct a rack that sits slightly crooked.

## Setting pocket positions

1. Home the machine.
2. With a tool nut in the spindle, jog until it is centered over the first pocket. Write down the machine X and Y.
3. Do the same at the last pocket.
4. Enter both in the macro editor. It spaces the pockets in between.
5. Lower carefully at the first pocket to find your tool change height (ATC_z).
6. Enter your tool setter position and reference height.

## Testing

- Check every position for your machine before the first run.
- Run the macro once with the spindle raised well above the rack, with no tool.
- Then try one tool, slowly, with nothing else in the way and your hand on the emergency stop.
- Try each pocket in turn before trusting a long job to it.
- After a restart the controller forgets the loaded tool. Set the tool number and measure again.
