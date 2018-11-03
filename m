From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-asm: fix build on macOS Mojave
Date: Sat, 03 Nov 2018 09:00:23 +0000
Message-ID: <49673.c435572120@nixpkgs.nixlore.dev>
In-Reply-To: <49673@nixpkgs.nixlore.dev>
References: <49673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49673#issuecomment-435572120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49673&attempt_id=b9d939eb-2d5b-480d-9621-e30c43e0f349)

Attempted: cargo-asm

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/3s2n2likc0yvhzqq3fj5n7mhwbrcb640-rustc-1.30.0.drv
  /nix/store/mxgv178gszfczmkcrrxrdlmxm2wfhssc-cargo-1.30.0.drv
  /nix/store/v3ssn5gpmslpakrczln4j7pwfmrqxlnw-cargo-asm-0.1.16.drv
waiting for locks or build slots...
/nix/store/0pihpzlrh1wj4kgk5kb9i2fpz93i9ysr-cargo-asm-0.1.16
```
