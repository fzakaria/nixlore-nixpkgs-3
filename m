From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-gc: init at 0.1.6
Date: Mon, 13 Aug 2018 06:07:24 +0000
Message-ID: <44968.c412416760@nixpkgs.nixlore.dev>
In-Reply-To: <44968@nixpkgs.nixlore.dev>
References: <44968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44968#issuecomment-412416760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44968&attempt_id=f59a0e23-5d87-4f7d-94be-69e99e2705c0)

Attempted: wasm-gc

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6
shrinking /nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6/bin/wasm-gc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6/bin
patching script interpreter paths in /nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6
checking for references to /build in /nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6...
/nix/store/1wcil2g6fcik51dl9a4r8v81sppw739f-wasm-gc-0.1.6
```
