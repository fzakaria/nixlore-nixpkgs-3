From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkeyboardconfig: 2.23.1 -> 2.24, Fixes issue with polish symbols syntax
Date: Mon, 09 Jul 2018 03:21:01 +0000
Message-ID: <43232.c403348985@nixpkgs.nixlore.dev>
In-Reply-To: <43232@nixpkgs.nixlore.dev>
References: <43232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43232#issuecomment-403348985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43232&attempt_id=d4492910-d332-4684-8a57-7147a6b824ef)

Attempted: xorg.xkeyboardconfig

Partial log (click to expand)
```
make[2]: Leaving directory '/build/xkeyboard-config-2.24'
make[1]: Leaving directory '/build/xkeyboard-config-2.24'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/241b6gnwgm3h00bh52v058v3nwlwxjyb-xkeyboard-config-2.24
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/241b6gnwgm3h00bh52v058v3nwlwxjyb-xkeyboard-config-2.24/lib
patching script interpreter paths in /nix/store/241b6gnwgm3h00bh52v058v3nwlwxjyb-xkeyboard-config-2.24
checking for references to /build in /nix/store/241b6gnwgm3h00bh52v058v3nwlwxjyb-xkeyboard-config-2.24...
/nix/store/241b6gnwgm3h00bh52v058v3nwlwxjyb-xkeyboard-config-2.24
```
