From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vault: 0.9.4 -> 0.9.5, fix test
Date: Wed, 07 Mar 2018 23:18:31 +0000
Message-ID: <36458.c371320709@nixpkgs.nixlore.dev>
In-Reply-To: <36458@nixpkgs.nixlore.dev>
References: <36458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36458#issuecomment-371320709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36458&attempt_id=da1485fe-f598-4e4f-895f-5db7b7d505f0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5
shrinking /nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5/bin/vault
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5/bin 
patching script interpreter paths in /nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5
checking for references to /tmp/nix-build-vault-0.9.5.drv-0 in /nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5...
cannot find section .dynamic
/nix/store/p5k73byyv468arqr4p5cs6rnxi49pkga-vault-0.9.5
```
