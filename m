From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Thu, 12 Jul 2018 23:58:47 +0000
Message-ID: <43444.c404685904@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-404685904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43444&attempt_id=40840868-6ca1-4533-b0f9-72c0df6614a5)

Attempted: idris

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0/doc to /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0
checking for references to /tmp/nix-build-base-1.3.0.drv-0 in /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0...
building path(s) ‘/nix/store/46kzhiyifqmaipg40jkgl0wsgc9zkmkj-idris-1.3.0’
/nix/store/gdskxkj82lir32qdwlrxfkb7czx1x5ba-idris-1.3.0/nix-support:
propagated-build-inputs: /nix/store/ir96n2xz98hvnniz8y3fb6vscvc8isif-base-1.3.0/nix-support/propagated-build-inputs
/nix/store/46kzhiyifqmaipg40jkgl0wsgc9zkmkj-idris-1.3.0
```
