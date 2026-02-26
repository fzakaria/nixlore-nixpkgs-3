From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Thu, 26 Feb 2026 21:28:18 +0000
Message-ID: <490242.c3969333795@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#issuecomment-3969333795
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260226212818.obKUCguPl7KpAcYjE8ykL820KWuJOA7R_z8T30h_Wck@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490242`
Commit: [`3e9f8cb44f9559b6c20bf002d7eb13a9c3824213`](https://github.com/NixOS/nixpkgs/commit/3e9f8cb44f9559b6c20bf002d7eb13a9c3824213) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e9f8cb44f9559b6c20bf002d7eb13a9c3824213..pull/490242/head))
Merge: [`6d2e55a4a173dfd60d0e1b2280c07deecdf8eeac`](https://github.com/NixOS/nixpkgs/commit/6d2e55a4a173dfd60d0e1b2280c07deecdf8eeac)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22457726302

---
### `x86_64-linux`

  :x: 1 package failed to build:

- torch-mlir

---

Error logs: `x86_64-linux`

torch-mlir
<pre>[4734/4737] Copying python source /build/source/python/torch_mlir/tools/import_onnx/__main__.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/import_onnx/__main__.py
[4735/4737] Copying python source /build/source/python/torch_mlir/_mlir_libs/_site_initialize_0.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_site_initialize_0.py
[4736/4737] Copying python source /build/source/python/torch_mlir/tools/opt/__main__.py -&gt; /build/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/opt/__main__.py
[4737/4737] Linking CXX shared module tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_stablehlo.cpython-313-x86_64-linux-gnu.so
buildPhase completed in 1 hours 56 minutes 16 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/dzd61fnzhmzl7lp84pdvxmf2857q5q2a-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/dzd61fnzhmzl7lp84pdvxmf2857q5q2a-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/dzd61fnzhmzl7lp84pdvxmf2857q5q2a-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/dzd61fnzhmzl7lp84pdvxmf2857q5q2a-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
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
buildPhase completed in 1 hours 19 minutes 59 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/aqrlcampnr8i4n59663syw0f7vvhp3y3-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/aqrlcampnr8i4n59663syw0f7vvhp3y3-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/aqrlcampnr8i4n59663syw0f7vvhp3y3-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/aqrlcampnr8i4n59663syw0f7vvhp3y3-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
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
<pre>[4732/4734] Copying python source /nix/build/nix-7233-2252486192/source/python/torch_mlir/tools/opt/__main__.py -&gt; /nix/build/nix-7233-2252486192/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/opt/__main__.py
[4733/4734] Copying python source /nix/build/nix-7233-2252486192/source/python/torch_mlir/tools/import_onnx/__main__.py -&gt; /nix/build/nix-7233-2252486192/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/tools/import_onnx/__main__.py
[4734/4734] Copying python source /nix/build/nix-7233-2252486192/source/python/torch_mlir/_mlir_libs/_site_initialize_0.py -&gt; /nix/build/nix-7233-2252486192/source/build/tools/torch-mlir/python_packages/torch_mlir/torch_mlir/_mlir_libs/_site_initialize_0.py
buildPhase completed in 1 hours 36 minutes 42 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
-- Install configuration: &quot;Release&quot;
-- Installing: /nix/store/p2kp53p8zyhhkzr63jm2yfmq07xg7gl4-torch-mlir-0-unstable-2026-02-12/lib/libLLVMDemangle.a
-- Installing: /nix/store/p2kp53p8zyhhkzr63jm2yfmq07xg7gl4-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupportLSP.a
-- Installing: /nix/store/p2kp53p8zyhhkzr63jm2yfmq07xg7gl4-torch-mlir-0-unstable-2026-02-12/lib/libLLVMSupport.a
-- Installing: /nix/store/p2kp53p8zyhhkzr63jm2yfmq07xg7gl4-torch-mlir-0-unstable-2026-02-12/lib/libLLVMTableGen.a
CMake Error at build/utils/TableGen/Basic/cmake_install.cmake:41 (file):
  file INSTALL cannot find
  &quot;/nix/build/nix-7233-2252486192/source/build/lib/libLLVMTableGenBasic.a&quot;:
  No such file or directory.
Call Stack (most recent call first):
  build/utils/TableGen/cmake_install.cmake:42 (include)
  build/cmake_install.cmake:57 (include)

</pre>
