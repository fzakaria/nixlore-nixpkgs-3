From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clib: 1.8.0 -> 1.8.1
Date: Fri, 07 Sep 2018 06:53:37 +0000
Message-ID: <46292.c419341501@nixpkgs.nixlore.dev>
In-Reply-To: <46292@nixpkgs.nixlore.dev>
References: <46292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46292#issuecomment-419341501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46292&attempt_id=2223cd0a-9441-40e9-bec9-ae6a3f64a46d)

Attempted: clib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1
shrinking /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1/bin/clib-install
shrinking /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1/bin/clib
shrinking /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1/bin/clib-search
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1/bin
patching script interpreter paths in /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1
checking for references to /build in /nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1...
/nix/store/h93dx5jp709sjhsj6wad53zcg4zsm7jm-clib-1.8.1
```
