From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 23:06:21 +0000
Message-ID: <46108.c418909766@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418909766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=99e7f046-515e-4be5-93fd-304254e3ddfb)

Attempted: stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: dhcpcd

Partial log (click to expand)
```
[ 66%] Building NVPTXGenSubtargetInfo.inc...
[ 66%] Updating NVPTXGenSubtargetInfo.inc...
[ 66%] Built target NVPTXCommonTableGen
Scanning dependencies of target LLVMNVPTXCodeGen
building of '/nix/store/dzbnwpxv7xwhr2yicsd44ax9mxmpa5rd-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/838bnnmcj14kibbfr7z3w0yvyik5nd8k-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3f0agwbd4842fvhck86hl4c4kydp2zxz-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/724bry6jw2a8vb0abq6gxr4l82jg0cad-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv': 4 dependencies couldn't be built
error: build of '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv' failed
```
