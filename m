From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 03:56:54 +0000
Message-ID: <598757.c7505322513@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7505322513
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208035654.gIg2aFRjWlAg6bGkLW76IKwktNWJeZ26IYbbUS_qvQ0@z>

Full, slow build. Rebuilds will pick a single gfx target.
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598757 --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`
Commit: `b3dae2f6f0abcd258a6126b0c1114eedba2de722`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- rocmPackages_10.composable_kernel_base

  ✅ 71 packages built:

- libdivide
- rocmPackages_10.amdsmi
- rocmPackages_10.ck4inductor
- rocmPackages_10.clang (rocmPackages_10.llvm.clang, rocmPackages_10.llvm.rocm-toolchain, rocmPackages_10.rocm-toolchain)
- rocmPackages_10.aqlprofile
- rocmPackages_10.clr
- rocmPackages_10.composable_kernel
- rocmPackages_10.hip-common
- rocmPackages_10.half
- rocmPackages_10.hipblas-common
- rocmPackages_10.hipblaslt
- rocmPackages_10.hipcc
- rocmPackages_10.hipcub
- rocmPackages_10.hipfft
- rocmPackages_10.hipfile
- rocmPackages_10.hipfort
- rocmPackages_10.hipify
- rocmPackages_10.hiprand
- rocmPackages_10.hiprt
- rocmPackages_10.hipblas
- rocmPackages_10.hipsparse
- rocmPackages_10.hipsolver
- rocmPackages_10.llvm.bintools
- rocmPackages_10.llvm.clang-unwrapped
- rocmPackages_10.llvm.compiler-rt (rocmPackages_10.llvm.compiler-rt-libc)
- rocmPackages_10.llvm.libcxx
- rocmPackages_10.llvm.lld
- rocmPackages_10.llvm.llvm
- rocmPackages_10.openmp (rocmPackages_10.llvm.openmp)
- rocmPackages_10.stdenv (rocmPackages_10.rocmClangStdenv)
- rocmPackages_10.hipsparselt
- rocmPackages_10.miopen (rocmPackages_10.miopen-hip)
- rocmPackages_10.aotriton
- rocmPackages_10.migraphx
- rocmPackages_10.mivisionx-cpu
- rocmPackages_10.mivisionx (rocmPackages_10.mivisionx-hip)
- rocmPackages_10.mpi (rocmPackages_10.openmpi)
- rocmPackages_10.rocalution
- rocmPackages_10.rocblas
- rocmPackages_10.rocdbgapi
- rocmPackages_10.rocfft
- rocmPackages_10.rocgdb
- rocmPackages_10.rocm-cmake
- rocmPackages_10.rocm-comgr
- rocmPackages_10.rocm-core
- rocmPackages_10.rocm-device-libs
- rocmPackages_10.rdc
- rocmPackages_10.rocm-runtime
- rocmPackages_10.rocm-smi
- rocmPackages_10.rocm-tests
- rocmPackages_10.rocminfo
- rocmPackages_10.rocmlir (rocmPackages_10.rocmlir-rock)
- rocmPackages_10.rocprim
- rocmPackages_10.rocprof-compute-viewer
- rocmPackages_10.rocprof-trace-decoder
- rocmPackages_10.rocm-docs-core
- rocmPackages_10.rocprofiler-register
- rocmPackages_10.rocprofiler
- rocmPackages_10.rocprofiler-sdk
- rocmPackages_10.rocrand
- rocmPackages_10.rocr-debug-agent
- rocmPackages_10.rocshmem
- rocmPackages_10.rocsparse
- rocmPackages_10.rocthrust
- rocmPackages_10.roctracer
- rocmPackages_10.rocwmma
- rocmPackages_10.rpp (rocmPackages_10.rpp-hip)
- rocmPackages_10.rpp-cpu
- rocmPackages_10.tensile
- rocmPackages_10.rccl
- rocmPackages_10.rocsolver
