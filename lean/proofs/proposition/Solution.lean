-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.StatisticalMechanics.TensorHighTemperatureLeadingClasses

open D5.S3.StatisticalMechanics.TensorHighTemperatureLeadingClasses (result transpositionClass)
open D5.S3.Combinatorics.Partitions.ColouredOddMultiplicity (onesPartition)
open D5.S1.Recurrence.Partitions.GawronUlasFactorialSignConjecture (partition126_parts)

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn s hs
  have hIdentity : onesPartition n = TensorHighTemperature.identity n := by
    apply Nat.Partition.ext
    rfl
  have hTransposition : transpositionClass n = TensorHighTemperature.transposition n hn := by
    apply Nat.Partition.ext
    change (transpositionClass n).parts = 2 ::ₘ Multiset.replicate (n - 2) 1
    rw [transpositionClass, dite_eq_left hn, partition126_parts]
    simp only [Nat.mul_one, Nat.mul_zero, Nat.sub_zero, Nat.add_zero,
      Multiset.replicate_zero, Multiset.replicate_one, Multiset.add_zero]
    change Multiset.replicate (n - 2) 1 + {2} = _
    rw [Multiset.add_comm, Multiset.singleton_add]
  rw [← hIdentity, ← hTransposition]
  exact result n hn s hs
