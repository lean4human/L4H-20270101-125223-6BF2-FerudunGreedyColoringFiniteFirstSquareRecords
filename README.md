# Finite first-square records in Ferudun’s greedy coloring

## Original statement

For the greedy square coloring, verify the 34 printed first diagonal indices, for colors zero through 33. At each printed index, its diagonal cell is the only cell of that color in the whole square with that radius. Also verify the exclusion of color 34 through diagonal index 32769 and the seven initial diagonal values. The radius is the maximal coordinate in the inclusive square. In order of color, the expected indices are 0, 1, 3, 6, 12, 22, 28, 47, 102, 118, 239, 455, 742, 983, 1263, 1779, 2398, 2866, 3501, 4088, 5335, 6010, 7071, 9035, 10183, 11609, 13204, 15026, 17919, 19409, 22102, 24297, 27410, 30279. The expected initial values are $0,1,1,2,1,2,3$.

## Source or original work

Alper Ferudun, OEIS A401737, revision four. The source entry and preceding public inventory are cited.

## Definitions and assumptions

The array is indexed by natural pairs from zero. At each cell choose the least nonnegative color that does not complete a monochromatic axis-parallel square of a permitted positive side.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

First appearances of colors on the diagonal of a greedy square coloring

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401737.seq

Paper 6b372b35a963632cc7b96235 / 8 / root

SHA-256: 182ce5e41f96650a16000a8fcec2348a8993006a694e062bf4b992630a015f12

OEIS A401737, revision four, lines 2 to 10 and 11 to 18, record positions, finite checks, example and rule

%S A401737 0,1,3,6,12,22,28,47,102,118,239,455,742,983,1263,1779,2398,2866,3501,
%T A401737 4088,5335,6010,7071,9035,10183,11609,13204,15026,17919,19409,22102,
%U A401737 24297,27410,30279
%N A401737 Least k such that A401736(k) = n.
%C A401737 Conjecture: a(n) is also the least m such that color n occurs in the square [0,m]^2 of A401735, and (a(n),a(n)) is the only cell of color n in [0,a(n)]^2. This follows from the conjecture in A401735 and holds for n <= 33 (for n >= 28 by one computation only).
%C A401737 All terms come from the diagonal through n = 32769, computed by two separate programs. If a(34) exists, then a(34) > 32769.
%e A401737 a(3) = 6 because A401736(0)..A401736(6) = 0,1,1,2,1,2,3.
%o A401737 (Python)
%o A401737 def A(N):  # [A401736(0), ..., A401736(N-1)], A401736(n) = T(n,n)
%o A401737     T = [[0]*N for _ in range(N)]  # T[y][x] = T(x,y), filled row by row
%o A401737     for y in range(N):
%o A401737         for x in range(N):
%o A401737             s = {T[y][x-d] for d in range(1, min(x, y)+1) if T[y][x-d] == T[y-d][x] == T[y-d][x-d]}
%o A401737             T[y][x] = min(set(range(len(s)+1)) - s)
%o A401737     return [T[n][n] for n in range(N)]
