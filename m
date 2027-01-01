From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: fix CUDA tool lookup and SM 8.9 GPU checks
Date: Fri, 01 Jan 2027 09:54:38 +0000
Message-ID: <608562.c8278384203@nixpkgs.nixlore.dev>
In-Reply-To: <608562@nixpkgs.nixlore.dev>
References: <608562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608562#issuecomment-8278384203
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608562 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torch --package python3Packages.torch.tests --package python3Packages.triton.tests`
Commit: `46a19f3e6869f8d844400731064396701385677b`

---
### `x86_64-linux`

  ✅ 12 tests built:

- python3Packages.triton.tests.rocm-libamdhip64-path
- python3Packages.triton.tests.axpy-cuda
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.triton.tests.torchWithRocm
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.cpp-extension
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python3Packages.torch
