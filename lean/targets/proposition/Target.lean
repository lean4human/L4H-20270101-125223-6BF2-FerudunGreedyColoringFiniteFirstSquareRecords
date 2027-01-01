import Mathlib

def isExcludedSquareColor (array : Nat → Nat → Nat) (x y shade : Nat) : Prop :=
  ∃ side : Nat, 0 < side ∧ side ≤ x ∧ side ≤ y ∧
    array (x - side) (y - side) = shade ∧
    array (x - side) y = shade ∧
    array x (y - side) = shade

def followsGreedySquareRule (array : Nat → Nat → Nat) : Prop :=
  ∀ x y, IsLeast {shade : Nat | ¬ isExcludedSquareColor array x y shade} (array x y)

def firstDiagonalColor (array : Nat → Nat → Nat) (shade index : Nat) : Prop :=
  array index index = shade ∧ ∀ earlier < index, array earlier earlier ≠ shade

def firstSquareColor (array : Nat → Nat → Nat) (shade radius : Nat) : Prop :=
  firstDiagonalColor array shade radius ∧
  (∀ m < radius, ∀ x ≤ m, ∀ y ≤ m, array x y ≠ shade) ∧
  ∀ x ≤ radius, ∀ y ≤ radius, array x y = shade → x = radius ∧ y = radius

def publishedDiagonalIndices : List Nat :=
  [0, 1, 3, 6, 12, 22, 28, 47, 102, 118, 239, 455, 742, 983, 1263, 1779,
   2398, 2866, 3501, 4088, 5335, 6010, 7071, 9035, 10183, 11609, 13204,
   15026, 17919, 19409, 22102, 24297, 27410, 30279]

def firstSevenColors : List Nat :=
  [0, 1, 1, 2, 1, 2, 3]

def wishpool_target_prop : Prop :=
  ∀ array : Nat → Nat → Nat, followsGreedySquareRule array →
    (∀ n : Fin publishedDiagonalIndices.length,
      firstSquareColor array n.val (publishedDiagonalIndices.get n)) ∧
    (∀ i ≤ 32769, array i i ≠ 34) ∧
    ∀ i : Fin firstSevenColors.length, array i.val i.val = firstSevenColors.get i
