From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: modernize
Date: Sat, 19 Dec 2026 16:03:38 +0000
Message-ID: <594748.c7870193402@nixpkgs.nixlore.dev>
In-Reply-To: <594748@nixpkgs.nixlore.dev>
References: <594748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594748#issuecomment-7870193402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594748 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torch.tests`
Commit: `0725ea6ca31a53b51d7c871c9b90f4a576d61666`

---
### `x86_64-linux`

  ✅ 9 tests built:

- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.cpp-extension
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.torchaudio
