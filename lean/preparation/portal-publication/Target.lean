import Mathlib

/-- The stack is listed from top to bottom. An existing stack avoids both patterns,
so a new occurrence must start with the incoming entry. -/
def zhaoTable4BlocksPush (incoming : ℕ) : List ℕ → Bool
  | [] => false
  | upper :: rest =>
      match rest with
      | [] => false
      | lower :: _ =>
          decide (incoming < lower ∧ lower < upper) ||
            decide (lower < upper ∧ upper < incoming) ||
            zhaoTable4BlocksPush incoming rest

/-- Return the updated stack and the entries popped while retrying this push. -/
def zhaoTable4Push (incoming : ℕ) : List ℕ → List ℕ × List ℕ
  | [] => ([incoming], [])
  | top :: rest =>
      if zhaoTable4BlocksPush incoming (top :: rest) then
        let (stack, popped) := zhaoTable4Push incoming rest
        (stack, top :: popped)
      else
        (incoming :: top :: rest, [])

/-- Process the remaining input and then pop the stack from top to bottom. -/
def zhaoTable4Sort : List ℕ → List ℕ → List ℕ
  | [], stack => stack
  | incoming :: input, stack =>
      let (updated, popped) := zhaoTable4Push incoming stack
      popped ++ zhaoTable4Sort input updated

def zhaoTable4Has231After (first : ℕ) : List ℕ → Bool
  | [] => false
  | second :: rest =>
      (decide (first < second) && rest.any (fun third => decide (third < first))) ||
        zhaoTable4Has231After first rest

/-- Classical 231 containment. The three output positions may have gaps. -/
def zhaoTable4Has231 : List ℕ → Bool
  | [] => false
  | first :: rest => zhaoTable4Has231After first rest || zhaoTable4Has231 rest

def zhaoTable4SortingClassSize (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (Equiv.Perm (Fin n))).filter fun π =>
    zhaoTable4Has231 (zhaoTable4Sort (List.ofFn (fun i => (π i).val)) []) = false).card

/-- The nth Motzkin number, summing over the number of up steps of a Motzkin path. -/
def zhaoTable4Motzkin (n : ℕ) : ℕ :=
  Finset.sum (Finset.range (n / 2 + 1)) fun k =>
    Nat.choose n (2 * k) * (Nat.choose (2 * k) k / (k + 1))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → zhaoTable4SortingClassSize n = zhaoTable4Motzkin n
