From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: 2017-11-19 -> 0.1.2
Date: Wed, 04 Jul 2018 01:39:39 +0000
Message-ID: <42962.c402337947@nixpkgs.nixlore.dev>
In-Reply-To: <42962@nixpkgs.nixlore.dev>
References: <42962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42962#issuecomment-402337947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42962&attempt_id=f187cf43-3717-4c9b-ad1e-9e3dd0ab23ff)

Attempted: snowman

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2
shrinking /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2/bin/nocode
shrinking /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2/bin/snowman
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2/bin
patching script interpreter paths in /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2
checking for references to /build in /nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2...
postPatchMkspecs
/nix/store/74lcikvga5jr46w4fn1p7sxcifw417mj-snowman-0.1.2
```
