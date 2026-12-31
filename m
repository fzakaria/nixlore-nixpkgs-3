From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.23.2 -> 1.24.0
Date: Thu, 31 Dec 2026 18:03:36 +0000
Message-ID: <605394.c8261716910@nixpkgs.nixlore.dev>
In-Reply-To: <605394@nixpkgs.nixlore.dev>
References: <605394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605394#issuecomment-8261716910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605394`
Commit: `1a7c2b19ec8f3f253ba935e7ca3860635f8dbc7e`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- fotema
- ieda
- aider-chat-full
- ollaya
- markitdown-mcp
- hindsight-api-slim
- aider-chat-with-help
- python314Packages.mmcv
- python314Packages.nvidia-modelopt
- python314Packages.piper-phonemize
- python315Packages.piper-phonemize
- sitespeed-io
- vtk_9_6
- python314Packages.torchrl

  ✅ 163 packages built:

- aitrack
- crow-translate
- colmap
- colmapWithCuda
- deface
- calibre-no-speech
- ente-desktop
- docling (python314Packages.docling)
- calibre
- fcitx5-vinput
- adoptopenjdk-icedtea-web
- firefox-unwrapped
- firefoxpwa-unwrapped
- eyewitness
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- docling-serve (python314Packages.docling-serve)
- credsweeper (python314Packages.credsweeper)
- hieroglyphic
- hns
- hyprwhspr-rs
- icm
- firefox-devedition-unwrapped
- crewai (python314Packages.crewai)
- lacus
- librewolf-unwrapped
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- headroom
- magika (python314Packages.magika)
- magika-cli
- minari (python314Packages.minari)
- monado
- immich-ml
- murmure
- onnx
- onnxruntime
- libretranslate (python314Packages.libretranslate)
- openseeface
- handy
- markitdown (python314Packages.markitdown)
- piper-phonemize
- piper-tts
- python314Packages.ale-py
- frigate
- python314Packages.amd-quark
- python314Packages.argostranslate
- python314Packages.brax
- python314Packages.chromadb
- python314Packages.cleanlab
- adscan
- python314Packages.clu
- alpaca
- python314Packages.deepface
- opentrack
- python314Packages.docling-mcp
- python314Packages.docling-jobkit
- python314Packages.docling-slim
- python314Packages.daft
- python314Packages.edward
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.argos-translate-files
- python314Packages.flax
- python314Packages.gliner
- python314Packages.gymnasium
- python314Packages.evosax
- python314Packages.keras
- python314Packages.insightface
- python314Packages.langchain-chroma
- python314Packages.lacuscore
- python314Packages.lerobot
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.manifest-ml
- python314Packages.llm-sentence-transformers
- python314Packages.minisbd
- python314Packages.mtcnn
- python314Packages.botorch
- python314Packages.dm-sonnet
- python314Packages.onnx
- python314Packages.onnx-graphsurgeon
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxconverter-common
- python314Packages.onnxruntime
- python314Packages.onnxruntime-tools
- python314Packages.onnxscript
- python314Packages.onnxmltools
- python314Packages.nutpie
- python314Packages.onnxslim
- python314Packages.optimum-onnx
- python314Packages.numpyro
- python314Packages.pettingzoo
- python314Packages.pyopenjtalk-plus
- python314Packages.pytorch-pfn-extras
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.retina-face
- python314Packages.rlax
- python314Packages.rsl-rl-lib
- python314Packages.sentence-transformers
- python314Packages.sherpa-onnx
- python314Packages.shimmy
- python314Packages.skl2onnx
- python314Packages.skrl
- python314Packages.speechrecognition
- python314Packages.stable-baselines3
- python314Packages.pypasser
- python314Packages.tami4edgeapi
- python314Packages.optuna-dashboard
- python314Packages.tf2onnx
- python314Packages.flowjax
- python314Packages.tinygrad
- python314Packages.syne-tune
- python314Packages.torchlensmaker
- python314Packages.translatehtml
- python314Packages.tianshou
- ultralytics (python314Packages.ultralytics)
- python314Packages.distrax
- python314Packages.waymax
- python314Packages.unstructured-inference
- whisperx (python314Packages.whisperx)
- python314Packages.vmas
- rabbit-ng
- python315Packages.sherpa-onnx
- rclip
- python314Packages.tensorflow-probability
- python314Packages.helium
- rocmPackages.mivisionx (rocmPackages_7.mivisionx, rocmPackages_7.mivisionx-hip, rocmPackages.mivisionx-hip)
- rembg
- rocmPackages_10.migraphx
- rocmPackages_10.mivisionx (rocmPackages_10.mivisionx-hip)
- rocmPackages.migraphx (rocmPackages_7.migraphx)
- seagoat
- sherpa-onnx
- thunderbird-153-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-esr, thunderbirdPackages.thunderbird-153)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- unbook
- python314Packages.oryx
- python314Packages.bambi
- voxtype-onnx
- whisper-ctranslate2
- wyoming-faster-whisper
- wyoming-piper
- tests.home-assistant-components.tami4
- vectorcode
- vimPlugins.vectorcode-nvim
- smbcrawler
- python314Packages.ax-platform
- newelle
- owocr
- vcmi
- convertx
- open-webui
- paperless-ngx
- kikoplay
- rapidraw
- unstructured-api

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- python314Packages.mmcv
- python314Packages.nvidia-modelopt
- python314Packages.tinygrad
- aider-chat-with-help
- aider-chat-full
- python314Packages.torchrl
- paperless-ngx

  ✅ 67 packages built:

- calibre
- onnx
- python314Packages.ax-platform
- piper-tts
- python314Packages.daft
- python314Packages.distrax
- python314Packages.dm-sonnet
- python314Packages.edward
- immich-ml
- python314Packages.deepface
- python314Packages.evosax
- python314Packages.gymnasium
- python314Packages.amd-quark
- python314Packages.insightface
- python314Packages.langchain-huggingface
- python314Packages.lerobot
- frigate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.manifest-ml
- minari (python314Packages.minari)
- python314Packages.mtcnn
- python314Packages.nutpie
- python314Packages.onnx
- python314Packages.onnx-asr
- python314Packages.onnx-graphsurgeon
- python314Packages.onnx-ir
- python314Packages.onnxconverter-common
- python314Packages.onnxmltools
- python314Packages.onnxruntime-tools
- python314Packages.onnxscript
- python314Packages.onnxslim
- python314Packages.optimum-onnx
- python314Packages.optuna-dashboard
- python314Packages.oryx
- python314Packages.pettingzoo
- python314Packages.pytorch-pfn-extras
- python314Packages.retina-face
- python314Packages.rlax
- python314Packages.rsl-rl-lib
- python314Packages.sentence-transformers
- python314Packages.shimmy
- python314Packages.skl2onnx
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.syne-tune
- python314Packages.tensorflow-probability
- python314Packages.tf2onnx
- python314Packages.tianshou
- python314Packages.keras
- python314Packages.torchlensmaker
- ultralytics (python314Packages.ultralytics)
- python314Packages.vmas
- unbook
- wyoming-piper
- python314Packages.llm-sentence-transformers
- python314Packages.waymax
- python314Packages.ale-py
- python314Packages.cleanlab
- python314Packages.brax
- python314Packages.clu
- python314Packages.flowjax
- python314Packages.flax
- python314Packages.numpyro
- python314Packages.bambi
- python314Packages.botorch
- convertx
- open-webui

---
### `aarch64-darwin`

  ❌ 31 packages failed to build:

- deface
- python314Packages.nvidia-modelopt
- python314Packages.onnx-asr
- python314Packages.onnx-graphsurgeon
- python314Packages.onnx-ir
- python314Packages.llm-sentence-transformers
- python314Packages.onnxscript
- python314Packages.rsl-rl-lib
- python314Packages.sentence-transformers
- python314Packages.skl2onnx
- python314Packages.tinygrad
- python314Packages.torchlensmaker
- ultralytics (python314Packages.ultralytics)
- python314Packages.manifest-ml
- python314Packages.onnxmltools
- python314Packages.unstructured-inference
- python314Packages.langchain-huggingface
- piper-tts
- wyoming-piper
- python314Packages.amd-quark
- vectorcode
- python314Packages.llama-index-embeddings-huggingface
- vimPlugins.vectorcode-nvim
- python314Packages.mmcv
- headroom
- python314Packages.daft
- paperless-ngx
- aider-chat-with-help
- aider-chat-full
- open-webui
- unstructured-api

  ✅ 6 packages built:

- onnx
- python314Packages.onnx
- python314Packages.onnxconverter-common
- python314Packages.onnxruntime-tools
- python314Packages.onnxslim
- python314Packages.optimum-onnx

---

Error logs: `x86_64-linux`

fotema
<pre>  cargo:rerun-if-changed=hwcontext_wrapper.h
  cargo:rerun-if-changed=hwcontext_stubs/vulkan/vulkan.h
  cargo:rerun-if-changed=hwcontext_stubs/VideoToolbox/VideoToolbox.h
  cargo:rerun-if-changed=hwcontext_stubs/va/va.h
  cargo:rerun-if-changed=hwcontext_stubs/mfxvideo.h
  cargo:rerun-if-changed=hwcontext_stubs/mfx/mfxvideo.h

  --- stderr
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;

  thread &#x27;main&#x27; (5598) panicked at /build/fotema-2.5.2-vendor/source-registry-0/ffmpeg-sys-next-9.0.1/build.rs:1873:10:
  Unable to generate bindings: ClangDiagnostic(&quot;/nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;\n/nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;\n/nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;\n&quot;)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/app.fotema.Fotema.metainfo.xml
FAILED: [code=101] src/fotema
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/fotema src/fotema
ninja: build stopped: subcommand failed.</pre>

ieda
<pre>/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h: In function &#x27;void* absl::lts_20230125::container_internal::Allocate(Alloc*, size_t)&#x27;:
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:27: error: &#x27;uintptr_t&#x27; does not name a type [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected primary-expression before &#x27;void&#x27; [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |   ^~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected &#x27;:&#x27; before &#x27;void&#x27; [-Wtemplate-body]
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected primary-expression before &#x27;void&#x27; [-Wtemplate-body]
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected &#x27;)&#x27; before &#x27;void&#x27; [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |   ^~~~~~
[276/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/cutlayer_parser.cpp.o
[277/1238] Building CXX object src/database/manager/parser/liberty/CMakeFiles/liberty.dir/Lib.cc.o
[278/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/routinglayer_parser.cpp.o
ninja: build stopped: subcommand failed.</pre>

aider-chat-full
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-playwright-browser-help-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

ollaya
<pre>  thread &#x27;main&#x27; (3761) panicked at /build/ollaya-0.18.0-vendor/source-registry-0/ort-sys-2.0.0-rc.13/build/dynamic_link.rs:45:66:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
warning: unused dependency `ollaya-mlx-sys`
  --&gt; crates/ollaya-mlx/Cargo.toml:16:1
   |
16 | ollaya-mlx-sys.workspace = true
   | ^^^^^^^^^^^^^^
   |
   = note: `cargo::unused_dependencies` is set to `warn` by default
help: consider removing the dependency on `ollaya-mlx-sys`
warning: unused dependency `thiserror`
  --&gt; crates/ollaya-mlx/Cargo.toml:17:1
   |
17 | thiserror.workspace = true
   | ^^^^^^^^^
   |
help: consider removing the dependency on `thiserror`
warning: `ollaya-mlx` (manifest) generated 2 warnings</pre>

markitdown-mcp
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: markitdown_mcp
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;markitdown-mcp&#x27; derivation has version &#x27;0.1.8&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1a7&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

hindsight-api-slim
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built hindsight_api_slim-1.3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/hindsight-api-slim/dist /build/source/hindsight-api-slim
Unpacking to: unpacked/hindsight_api_slim-1.3.0...OK
Repacking wheel as ./hindsight_api_slim-1.3.0-py3-none-any.whl...OK
/build/source/hindsight-api-slim
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for hindsight_api_slim-1.3.0-py3-none-any.whl
  - sqlalchemy&lt;2.1,&gt;=2.0.44 not satisfied by version 2.1.10</pre>

aider-chat-with-help
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-help
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.nvidia-modelopt
<pre>tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-static_per_tensor]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-static_per_tensor]
  /build/source/tests/_test_utils/torch/quantization/tensor_quantizer_common.py:443: UserWarning: 1/1 amax entries of this TensorQuantizer are zero or NaN at export time, which means calibration never activated the corresponding layer or expert (or saw NaN activations). Substituting maxbound so the exported scaling factor stays positive. Consider increasing the calibration size if the layer is expected to be active.
    amax = quantizer.export_amax()

tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestBlockQuantCPU::test_complex_padding
  /build/source/modelopt/torch/quantization/nn/modules/tensor_quantizer.py:1090: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:375.)
    outputs = outputs[self._slices]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_private_table_preserves_nvfp4_carrier_dtype - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_biased_nvfp4_precision_contract[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[64] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[65] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_fp8_nvfp4_autoquant[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_onnx_export_cpu.py::test_nvfp4_exported_onnx_is_topologically_sorted - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
= 6 failed, 2733 passed, 36 skipped, 12 xfailed, 586 warnings in 483.04s (0:08:03) =</pre>

python314Packages.piper-phonemize
<pre>shrinking /nix/store/0g380p74f031lahjv33mkqgl298q7pfj-python3.14-piper-phonemize-2023.11.14-4/lib/python3.14/site-packages/piper_phonemize_cpp.cpython-314-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/0g380p74f031lahjv33mkqgl298q7pfj-python3.14-piper-phonemize-2023.11.14-4...
patching script interpreter paths in /nix/store/0g380p74f031lahjv33mkqgl298q7pfj-python3.14-piper-phonemize-2023.11.14-4
stripping (with command strip and flags -S -p) in /nix/store/0g380p74f031lahjv33mkqgl298q7pfj-python3.14-piper-phonemize-2023.11.14-4/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python315Packages.piper-phonemize
<pre>shrinking /nix/store/g9g8a41rpn1yfi3g9r5qgws198gq7a22-python3.15-piper-phonemize-2023.11.14-4/lib/python3.15/site-packages/piper_phonemize_cpp.cpython-315-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/g9g8a41rpn1yfi3g9r5qgws198gq7a22-python3.15-piper-phonemize-2023.11.14-4...
patching script interpreter paths in /nix/store/g9g8a41rpn1yfi3g9r5qgws198gq7a22-python3.15-piper-phonemize-2023.11.14-4
stripping (with command strip and flags -S -p) in /nix/store/g9g8a41rpn1yfi3g9r5qgws198gq7a22-python3.15-piper-phonemize-2023.11.14-4/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

sitespeed-io
<pre>npm error /nix/store/rbflbxxfk33xms0jpw3ybj48dy10fqdf-nodejs-26.15.1-source/include/node/node.h:1409:3: note: in expansion of macro &#x27;NODE_MODULE_X&#x27;
npm error  1409 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~
npm error ../src/binding.cc:151:1: note: in expansion of macro &#x27;NODE_MODULE&#x27;
npm error   151 | NODE_MODULE(cpufeatures, init)
npm error       | ^~~~~~~~~~~
npm error make: *** [cpufeatures.target.mk:117: Release/obj.target/cpufeatures/src/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/hhzhncar634jfmf4fzc7q3p16mkgjlka-nodejs-slim-26.15.1-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Linux 6.18.66
npm error gyp ERR! command &quot;/nix/store/q2wgv6lhpi150dfx867gvjcb2fzqrmi5-nodejs-slim-26.15.1/bin/node&quot; &quot;/nix/store/hhzhncar634jfmf4fzc7q3p16mkgjlka-nodejs-slim-26.15.1-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/source/node_modules/cpu-features
npm error gyp ERR! node -v v26.15.1
npm error gyp ERR! node-gyp -v v12.4.0
npm error gyp ERR! $npm_package_name cpu-features
npm error gyp ERR! $npm_package_version 0.0.10
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/n741422gi0hphlwqdlqyzm4xvnb1nc92-sitespeed-io-42.6.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

vtk_9_6
<pre>[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_param.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_update.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_utils.c.o
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_threadsafe.c:9:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
    9 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_utils.c:14:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
   14 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
[  6%] Linking C shared library ../../../lib/libvtkexodusII.so
[  6%] Linking CXX shared library ../../../../lib/libvtkxdmfcore.so
[  6%] Built target exodusII
[  6%] Built target vtkxdmfcore
[  6%] Linking CXX shared library ../../../../lib/libvtkfides.so
[  6%] Built target fides
[  6%] Linking CXX shared library ../../../lib/libvtkscn.so
[  6%] Built target scn
make: *** [Makefile:136: all] Error 2</pre>

python314Packages.torchrl
<pre>XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_partial_orientation_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_cartesian_waypoint_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_menagerie_ur5e_when_available - MenagerieEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ActionMaskConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[AggregatorConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[BurnInTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CatTensorsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CenterCropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[CropConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DTypeCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DeviceCastTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[DiscreteActionProjectionConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/test_collectors.py::TestCollectorRemoteHelpers::test_ray_map_fn_and_get_distant_attr - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/services/test_python_executor_service.py::TestPythonInterpreterWithService::test_interpreter_execution_with_service - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
= 3 failed, 25528 passed, 3542 skipped, 69 xfailed, 44411 warnings, 21 rerun in 935.92s (0:15:35) =</pre>

---

Error logs: `aarch64-linux`

python314Packages.nvidia-modelopt
<pre>tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-static_per_tensor]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-static_per_tensor]
  /build/source/tests/_test_utils/torch/quantization/tensor_quantizer_common.py:443: UserWarning: 1/1 amax entries of this TensorQuantizer are zero or NaN at export time, which means calibration never activated the corresponding layer or expert (or saw NaN activations). Substituting maxbound so the exported scaling factor stays positive. Consider increasing the calibration size if the layer is expected to be active.
    amax = quantizer.export_amax()

tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestBlockQuantCPU::test_complex_padding
  /build/source/modelopt/torch/quantization/nn/modules/tensor_quantizer.py:1090: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:375.)
    outputs = outputs[self._slices]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_private_table_preserves_nvfp4_carrier_dtype - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_biased_nvfp4_precision_contract[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[64] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[65] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_fp8_nvfp4_autoquant[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_onnx_export_cpu.py::test_nvfp4_exported_onnx_is_topologically_sorted - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
= 6 failed, 2237 passed, 28 skipped, 89 deselected, 12 xfailed, 581 warnings in 258.71s (0:04:18) =</pre>

python314Packages.tinygrad
<pre>FAILED test/runtime/test_ops.py::TestOps::test_strided_conv2d_simple - Exception: backward pass tensor 0 failed shape (2, 1, 5, 1):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 8 / 10 (80%)
First 5 mismatches are at indices:
 [0, 0, 1, 0]: 0.11557967960834503 (ACTUAL), 0.0 (DESIRED)
 [0, 0, 2, 0]: 1.4390783309936523 (ACTUAL), 1.1669001579284668 (DESIRED)
 [0, 0, 3, 0]: 0.11557967960834503 (ACTUAL), 0.0 (DESIRED)
 [0, 0, 4, 0]: 0.2721782326698303 (ACTUAL), 0.0 (DESIRED)
 [1, 0, 1, 0]: 0.11557967960834503 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 0.27217823
Max relative difference among violations: 0.23324889
 ACTUAL: array([[[[1.1669  ],
         [0.11558 ],
         [1.439078],...
 DESIRED: array([[[[1.1669],
         [0.    ],
         [1.1669],...
FAILED test/runtime/test_ops.py::TestOps::test_where - RuntimeError: Failed to initialize cpuinfo!
===== 7 failed, 4628 passed, 463 skipped, 42 xfailed in 115.51s (0:01:55) ======</pre>

aider-chat-with-help
<pre>copying aider/queries/tree-sitter-language-pack/csharp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/d-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/dart-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elisp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elixir-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elm-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/gleam-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/go-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/java-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/javascript-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/lua-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/matlab-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml_interface-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/pony-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/properties-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/python-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/r-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/racket-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack</pre>

aider-chat-full
<pre>        You can read more about &quot;package discovery&quot; on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don&#x27;t want &#x27;aider.website.share&#x27; to be distributed and are
        already explicitly excluding &#x27;aider.website.share&#x27; via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about &quot;package data files&quot; on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html

        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ***********************************************************************</pre>

python314Packages.torchrl
<pre>XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_construction_time_positions - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_partial_orientation_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_cartesian_waypoint_ik - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_menagerie_ur5e_when_available - MenagerieEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - assert None is not None
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_from_name - assert None is not None
FAILED test/test_inference_server.py::TestProcessSlotTransport::test_canonical_process_server_and_spawned_clients - AssertionError: assert None == 0
FAILED test/transforms/test_module_transforms.py::TestModuleTransform::test_ray_extension - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
FAILED test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_flow - torch.distributed.DistStoreError: wait timeout after 60000ms, keys: /weight...
FAILED test/test_collectors.py::TestCollectorGeneric::test_async_env_that_errors_with_healthy_worker - ValueError: Cannot close a process while it is still running. You should fi...
FAILED test/transforms/test_module_transforms.py::TestRayModuleTransform::test_ray_module_transform_scheme_collector - ray.exceptions.OutOfMemoryError: 1 worker(s) were killed due to the node ru...
= 7 failed, 24606 passed, 3541 skipped, 69 xfailed, 44315 warnings, 32 rerun in 3994.38s (1:06:34) =
/build/pytorch/third_party/ideep/mkl-dnn/third_party/xbyak_aarch64/src/util_impl_linux.h, 477: Can&#x27;t open MIDR_EL1 sysfs entry
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors</pre>

paperless-ngx
<pre>9.51s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_boosted
9.44s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_non_fulltext_rule_untouched
9.39s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_plus_prefix
9.33s call     src/paperless_ai/tests/test_embedding.py::test_get_embedding_model_huggingface
9.15s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_combined_query_rewritten
9.09s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_minus_prefix
9.07s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_no_match_unchanged
8.90s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_parenthesized_groups
8.87s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_note_prefix_rewritten
8.81s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_null_value_no_crash
8.77s call     src/documents/tests/search/test_migration_fulltext_query_field_prefixes.py::TestMigrateFulltextQueryFieldPrefixes::test_word_boundary_no_false_positive
7.37s call     src/paperless/tests/parsers/test_tesseract_parser.py::TestParsePdf::test_with_form_force
6.90s call     src/documents/tests/test_barcodes.py::TestBarcodeValues::test_consume_and_reprocess
5.76s call     src/paperless/tests/parsers/test_tesseract_parser.py::TestParsePdf::test_with_form_redo_no_archive_when_not_requested
5.66s call     src/paperless/tests/parsers/test_tesseract_parser.py::TestParseRotate::test_rotate_auto_mode
5.47s call     src/paperless/tests/parsers/test_tesseract_parser.py::TestParseMultiPage::test_multi_page_tiff_alpha_srgb
5.11s call     src/documents/tests/test_barcodes.py::TestBarcodeValues::test_reprocess_keeps_values[scan-fails]
=========================== short test summary info ============================
FAILED src/documents/tests/test_management_consumer.py::TestCommandWatch::test_consumes_new_file_reusing_queued_name - AssertionError: assert 0 == 1
====== 1 failed, 4820 passed, 13 skipped, 8 warnings in 160.11s (0:02:40) ======</pre>
