From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Idris: Wrap with IDRIS_CC
Date: Mon, 02 Jul 2018 02:37:56 +0000
Message-ID: <42855.c401656117@nixpkgs.nixlore.dev>
In-Reply-To: <42855@nixpkgs.nixlore.dev>
References: <42855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42855#issuecomment-401656117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42855&attempt_id=68a09845-9ef7-47ac-a5b3-61a30387d0b3)

Attempted: idris

Partial log (click to expand)
```
Installing 00base-idx.ibc to /nix/store/zjgvqj0gr2sn55lwya9v191s7z3zjxyv-base-1.3.0/libs/base
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zjgvqj0gr2sn55lwya9v191s7z3zjxyv-base-1.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zjgvqj0gr2sn55lwya9v191s7z3zjxyv-base-1.3.0
checking for references to /build in /nix/store/zjgvqj0gr2sn55lwya9v191s7z3zjxyv-base-1.3.0...
building '/nix/store/5ajbmgk1d2rqm24dkr6f1k9wr3dvs53g-idris-1.3.0.drv'...
/nix/store/2abwwl9fiasyg9504ys6h0608yyffnsj-idris-1.3.0/nix-support:
propagated-build-inputs: /nix/store/zjgvqj0gr2sn55lwya9v191s7z3zjxyv-base-1.3.0/nix-support/propagated-build-inputs
/nix/store/r39cbhfgrvlzzkv4699mcwfsydpncbnz-idris-1.3.0
```
