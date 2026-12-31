From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx{,-bin}: 0.32.4 -> 0.32.5
Date: Thu, 31 Dec 2026 18:53:06 +0000
Message-ID: <596898.c8262775387@nixpkgs.nixlore.dev>
In-Reply-To: <596898@nixpkgs.nixlore.dev>
References: <596898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596898#issuecomment-8262775387
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596898`
Commit: `63ec9a6d0b1ff7d8f863265fcf6a90e071091f0c`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.mflux
- python313Packages.mflux

  ✅ 4 packages built:

- python313Packages.mlx
- python314Packages.mlx
- python313Packages.mlx-lm
- python314Packages.mlx-lm

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python314Packages.mflux
- python313Packages.mflux

  ✅ 4 packages built:

- python313Packages.mlx
- python314Packages.mlx
- python314Packages.mlx-lm
- python313Packages.mlx-lm

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- python313Packages.mflux
- python314Packages.mflux
- python313Packages.mlx-lm
- python314Packages.mlx-lm
- ramalama

  ✅ 10 packages built:

- python313Packages.mlx-bin
- python313Packages.mlx
- python313Packages.mlx-metal
- python313Packages.mlx-metal-macos15
- python313Packages.mlx-metal-macos26
- python314Packages.mlx
- python314Packages.mlx-bin
- python314Packages.mlx-metal
- python314Packages.mlx-metal-macos15
- python314Packages.mlx-metal-macos26

---

python314Packages.mflux
<pre>        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0]]], dtype=int32), ...}
model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 40164312

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 40164312 &lt; (0.8 * 40229848)
==== 1 failed, 4023 passed, 151 skipped, 90 deselected in 193.20s (0:03:13) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.mflux
<pre>        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0]]], dtype=int32), ...}
model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 40113528

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 40113528 &lt; (0.8 * 40450936)
==== 1 failed, 4023 passed, 151 skipped, 90 deselected in 195.09s (0:03:15) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

python314Packages.mflux
<pre>        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0]]], dtype=int32), ...}
model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 40164600

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 40164600 &lt; (0.8 * 40230136)
==== 1 failed, 4023 passed, 151 skipped, 90 deselected in 258.53s (0:04:18) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.mflux
<pre>        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0]]], dtype=int32), ...}
model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 40383900

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 40383900 &lt; (0.8 * 40245276)
==== 1 failed, 4023 passed, 151 skipped, 90 deselected in 256.97s (0:04:16) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---

python313Packages.mflux
<pre>model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 39920808

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/image_generation/test_qwen_image21_edit_extras.py::test_verify_retries_survive_the_low_ram_memory_saver - KeyError: &#x27;memory_size&#x27;
FAILED tests/pid_decoder/test_pixdit_attention.py::test_flash_sdpa_avoids_materializing_dense_scores - AssertionError: peak 1.13GB suggests dense fallback (scores are 1.00GB)
FAILED tests/test_qwen3_vl_shared_encoder.py::test_shared_qwen3_vl_pieces_reproduce_the_recorded_outputs - AssertionError:
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 39920808 &lt; (0.8 * 40180380)
==== 4 failed, 4024 passed, 151 skipped, 86 deselected in 162.33s (0:02:42) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.mflux
<pre>model      = Module(
  (transformer): Flux2Transformer(
    (pos_embed): Flux2PosEmbed()
    (time_guidance_embed): Flux2TimestepGu...False)
    )
    (proj_out): LoRALinear(
      (linear): Linear(input_dims=128, output_dims=32, bias=False)
    )
  )
)
ordered_peak = 40384724

tests/training/test_gradient_checkpointing.py:128: AssertionError
=========================== short test summary info ============================
FAILED tests/image_generation/test_qwen_image21_edit_extras.py::test_verify_retries_survive_the_low_ram_memory_saver - KeyError: &#x27;memory_size&#x27;
FAILED tests/pid_decoder/test_pixdit_attention.py::test_flash_sdpa_avoids_materializing_dense_scores - AssertionError: peak 1.13GB suggests dense fallback (scores are 1.00GB)
FAILED tests/test_qwen3_vl_shared_encoder.py::test_shared_qwen3_vl_pieces_reproduce_the_recorded_outputs - AssertionError:
FAILED tests/training/test_gradient_checkpointing.py::test_ordered_backward_lowers_peak_memory_below_plain_checkpointing - assert 40384724 &lt; (0.8 * 40451284)
==== 4 failed, 4024 passed, 151 skipped, 86 deselected in 141.16s (0:02:21) ====
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
