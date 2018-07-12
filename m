From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: don't wrap, shouldn't be needed (and might be wrong)
Date: Thu, 12 Jul 2018 18:39:23 +0000
Message-ID: <43425.c404610099@nixpkgs.nixlore.dev>
In-Reply-To: <43425@nixpkgs.nixlore.dev>
References: <43425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43425#issuecomment-404610099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43425&attempt_id=de039f21-304c-4899-bcdb-50048e877ee1)

Attempted: radare2-cutter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5
shrinking /nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5/bin/Cutter
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5/bin
patching script interpreter paths in /nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5
checking for references to /build in /nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/5a9xali9bfy06kv2zwkxmk6hh29jbi3y-radare2-cutter-1.5
```
