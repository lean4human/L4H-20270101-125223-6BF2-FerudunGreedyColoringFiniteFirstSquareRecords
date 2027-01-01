# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite first-square records in Ferudun’s greedy coloring

## Original statement

    For the greedy square coloring, verify the 34 printed first diagonal indices, for colors zero through 33. At each printed index, its diagonal cell is the only cell of that color in the whole square with that radius. Also verify the exclusion of color 34 through diagonal index 32769 and the seven initial diagonal values. The radius is the maximal coordinate in the inclusive square. In order of color, the expected indices are 0, 1, 3, 6, 12, 22, 28, 47, 102, 118, 239, 455, 742, 983, 1263, 1779, 2398, 2866, 3501, 4088, 5335, 6010, 7071, 9035, 10183, 11609, 13204, 15026, 17919, 19409, 22102, 24297, 27410, 30279. The expected initial values are $0,1,1,2,1,2,3$.

## Source or original work

    Alper Ferudun, OEIS A401737, revision four. The source entry and preceding public inventory are cited.

## Definitions and assumptions

    The array is indexed by natural pairs from zero. At each cell choose the least nonnegative color that does not complete a monochromatic axis-parallel square of a permitted positive side.
