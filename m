From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: 7.2.0 -> 7.2.1
Date: Sun, 20 Dec 2026 16:08:53 +0000
Message-ID: <605098.c7889995372@nixpkgs.nixlore.dev>
In-Reply-To: <605098@nixpkgs.nixlore.dev>
References: <605098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605098#issuecomment-7889995372
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605098 --pkgs=pkgsCuda --tests --skip-package pkgsCuda.blender-oneapi`
Commit: `192228042ee13a621da0bb3de8a1863a6fc6a605`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsCuda.intelLlvmStdenv.tests.succeedOnFailure
- pkgsCuda.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64

  ✅ 5 packages built:

- pkgsCuda.intel-llvm
- pkgsCuda.intelLlvmStdenv
- pkgsCuda.oneMath
- pkgsCuda.generic-sycl-components
- pkgsCuda.onedpl (pkgsCuda.intel-llvm.tests.onedpl)
