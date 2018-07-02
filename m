From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json_1_2_1: Bump dhall dep
Date: Mon, 02 Jul 2018 09:18:43 +0000
Message-ID: <42862.c401728560@nixpkgs.nixlore.dev>
In-Reply-To: <42862@nixpkgs.nixlore.dev>
References: <42862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42862#issuecomment-401728560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42862&attempt_id=bd949f54-5664-4c5f-865f-484d65b1884a)

Attempted: haskellPackages.dhall-json_1_2_1

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sh79m9rv4r65q85639arbpbk63vqq34r-dhall-json-1.2.1/lib  /nix/store/sh79m9rv4r65q85639arbpbk63vqq34r-dhall-json-1.2.1/bin
patching script interpreter paths in /nix/store/sh79m9rv4r65q85639arbpbk63vqq34r-dhall-json-1.2.1
checking for references to /build in /nix/store/sh79m9rv4r65q85639arbpbk63vqq34r-dhall-json-1.2.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/zgd0asr11apc1fz8xwr2p8kix5z6ha6d-dhall-json-1.2.1-doc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zgd0asr11apc1fz8xwr2p8kix5z6ha6d-dhall-json-1.2.1-doc
checking for references to /build in /nix/store/zgd0asr11apc1fz8xwr2p8kix5z6ha6d-dhall-json-1.2.1-doc...
/nix/store/sh79m9rv4r65q85639arbpbk63vqq34r-dhall-json-1.2.1
```
