# Week 2 Lab: System Verilog

Fill out this readme as required by lab guidance

## Questions
3. Exercise 1 uses exhaustive testing because its purely combinational input space is small enough to enumerate every possible combination, guaranteeing complete correctness but only feasible for narrow inputs. Exercise 2 uses sampled testing because the sequential nature and wider input bus make exhaustion impractical, so carefully chosen corner-case initial values are run for many cycles; this is fast and targets known edge cases but risks missing bugs triggered by untested values. Exercise 3 uses random testing because the combined input width creates a space far too large to exhaust or meåaningfully hand-pick from, so randomization provides broad, unbiased coverage that can catch unexpected bugs, though it offers no guarantee that any specific corner case is hit and can be harder to reproduce without a fixed seed.