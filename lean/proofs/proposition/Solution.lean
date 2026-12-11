-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumChannels.WallmanFlammiaTwoContractivity

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd Λ G _ hTrace hDesign hNonunitary
  let channel : D5.S3.Quantum.Foundation.FiniteStateChannel.QuantumChannel (Fin d) (Fin d) :=
    ⟨Λ, hTrace⟩
  exact @D5.S3.QuantumChannels.WallmanFlammiaTwoContractivity.result
    d hd channel G _ hDesign hNonunitary
