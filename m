From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.8 -> 0.4.9
Date: Thu, 26 Apr 2018 10:23:43 +0000
Message-ID: <39533.c384590136@nixpkgs.nixlore.dev>
In-Reply-To: <39533@nixpkgs.nixlore.dev>
References: <39533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39533#issuecomment-384590136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39533&attempt_id=1519f90a-3b88-491e-b71a-2e5730178179)

Attempted: libwps

Partial log (click to expand)
```
shrinking /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/bin/wks2csv
shrinking /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/bin/wps2text
shrinking /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/bin/wps2raw
shrinking /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/bin/wps2html
shrinking /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/lib/libwps-0.4.so.4.0.9
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/lib  /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9/bin
patching script interpreter paths in /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9
checking for references to /build in /nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9...
/nix/store/r9bpy1405a3gfn51kyzwz8f1c4mqjdhn-libwps-0.4.9
```
