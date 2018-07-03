From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 15:47:34 +0000
Message-ID: <42918.c402203810@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402203810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=584f8304-e16b-4999-ba70-8ab54978f86e)

Attempted: sage

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bpwgxg99z97r9ldhpl6vkjflpfg8igdb-R-3.4.4-wrapper
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpwgxg99z97r9ldhpl6vkjflpfg8igdb-R-3.4.4-wrapper/bin
patching script interpreter paths in /nix/store/bpwgxg99z97r9ldhpl6vkjflpfg8igdb-R-3.4.4-wrapper
checking for references to /build in /nix/store/bpwgxg99z97r9ldhpl6vkjflpfg8igdb-R-3.4.4-wrapper...
cannot build derivation '/nix/store/ppfpccxlwp741h3a1rrvqyr48g9dr6b3-sage-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kkvik4kzg19nz08yasiii3cnr3c1rjnn-sage-with-env-8.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ra2hzpvpqiv1nhim8n56jhkvv2cxz3yf-sage-8.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ryb3p9myhm3sc053az7i8dfwl97v52dh-sage-wrapper-8.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ryb3p9myhm3sc053az7i8dfwl97v52dh-sage-wrapper-8.2.drv' failed
```
