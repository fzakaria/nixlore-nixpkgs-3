From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Tue, 17 Jul 2018 12:56:00 +0000
Message-ID: <43644.c405571953@nixpkgs.nixlore.dev>
In-Reply-To: <43644@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#issuecomment-405571953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43644&attempt_id=ccd402e4-7944-40ea-a45e-743ce59a6868)

Attempted: ksonnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin
shrinking /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin/bin/generate
shrinking /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin/bin/ks
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin/bin
patching script interpreter paths in /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin
checking for references to /build in /nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin...
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
/nix/store/cvbxh8d4fmdx2nmsz4h0fjf388fgdrzs-ksonnet-0.11.0-bin
```
