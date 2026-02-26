From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Thu, 26 Feb 2026 02:40:25 +0000
Message-ID: <490242.c3963616079@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#issuecomment-3963616079
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260226024025.qVRIXdAvBa_dX7qYBY6A1V1GduesWyDjTj_TPqsJnMY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490242`
Commit: [`05ef592113b0cf530e064742ef12deaefe7d3665`](https://github.com/NixOS/nixpkgs/commit/05ef592113b0cf530e064742ef12deaefe7d3665) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05ef592113b0cf530e064742ef12deaefe7d3665..pull/490242/head))
Merge: [`c77fcf0a22ece820a6157297193e564d91312b6e`](https://github.com/NixOS/nixpkgs/commit/c77fcf0a22ece820a6157297193e564d91312b6e)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22422770720

---
### `x86_64-linux`

  :x: 1 package failed to build:

- torch-mlir

---

Error logs: `x86_64-linux`

torch-mlir
<pre>[4734/4737] Copying python source /build/source/python/torch_mlir/tools/import_onnx/__main__.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/import_onnx/__main__.py
[4735/4737] Copying python source /build/source/python/torch_mlir/tools/opt/__main__.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/opt/__main__.py
[4736/4737] Copying python source /build/source/python/torch_mlir/_mlir_libs/_site_initialize_0.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_site_initialize_0.py
[4737/4737] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_stablehlo.cpython-313-x86_64-linux-gnu.so
buildPhase completed in 1 hours 48 minutes 33 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/yr85w0hz5pswwdf7p6jw139rhf70whmr-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/yr85w0hz5pswwdf7p6jw139rhf70whmr-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/yr85w0hz5pswwdf7p6jw139rhf70whmr-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/yr85w0hz5pswwdf7p6jw139rhf70whmr-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
CMake Error at build/utils/TableGen/Basic/cmake_install.cmake:46 (file):
  file INSTALL cannot find &quot;/build/source/build/lib/libLLVMTableGenBasic.a&quot;:
  No such file or directory.
Call Stack (most recent call first):
  build/utils/TableGen/cmake_install.cmake:47 (include)
  build/cmake_install.cmake:62 (include)

</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- torch-mlir

---

Error logs: `aarch64-linux`

torch-mlir
<pre>[4731/4734] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_mlirExecutionEngine.cpython-313-aarch64-linux-gnu.so
[4732/4734] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_mlirRegisterEverything.cpython-313-aarch64-linux-gnu.so
[4733/4734] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_torchMlir.cpython-313-aarch64-linux-gnu.so
[4734/4734] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_stablehlo.cpython-313-aarch64-linux-gnu.so
buildPhase completed in 1 hours 21 minutes 35 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/rbjks5ia0gyvyj6bh9w2fdhg78kg7zk1-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/rbjks5ia0gyvyj6bh9w2fdhg78kg7zk1-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/rbjks5ia0gyvyj6bh9w2fdhg78kg7zk1-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/rbjks5ia0gyvyj6bh9w2fdhg78kg7zk1-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
CMake Error at build/utils/TableGen/Basic/cmake_install.cmake:46 (file):
  file INSTALL cannot find &quot;/build/source/build/lib/libLLVMTableGenBasic.a&quot;:
  No such file or directory.
Call Stack (most recent call first):
  build/utils/TableGen/cmake_install.cmake:47 (include)
  build/cmake_install.cmake:62 (include)

</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- torch-mlir

---

Error logs: `aarch64-darwin`

torch-mlir
<pre>[4732/4734] Copying python source /nix/build/nix-3161-4060496049/source/python/torch_mlir/tools/import_onnx/__main__.py -&gt; /nix/build/nix-3161-4060496049/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/import_onnx/__main__.py
[4733/4734] Copying python source /nix/build/nix-3161-4060496049/source/python/torch_mlir/tools/opt/__main__.py -&gt; /nix/build/nix-3161-4060496049/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/opt/__main__.py
[4734/4734] Copying python source /nix/build/nix-3161-4060496049/source/python/torch_mlir/_mlir_libs/_site_initialize_0.py -&gt; /nix/build/nix-3161-4060496049/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_site_initialize_0.py
buildPhase completed in 1 hours 33 minutes 27 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/9pk2zgawhvjh9i40s6a7z1gwgf9nnhyj-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/9pk2zgawhvjh9i40s6a7z1gwgf9nnhyj-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/9pk2zgawhvjh9i40s6a7z1gwgf9nnhyj-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/9pk2zgawhvjh9i40s6a7z1gwgf9nnhyj-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
CMake Error at build/utils/TableGen/Basic/cmake_install.cmake:41 (file):
  file INSTALL cannot find
  &quot;/nix/build/nix-3161-4060496049/source/build/lib/libLLVMTableGenBasic.a&quot;:
  No such file or directory.
Call Stack (most recent call first):
  build/utils/TableGen/cmake_install.cmake:42 (include)
  build/cmake_install.cmake:57 (include)

</pre>
