From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 15:31:51 +0000
Message-ID: <46319.c419477304@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419477304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=b8cc11c1-8ffd-4d35-9a02-be0cd0d45cf8)

Attempted: sbcl

Partial log (click to expand)
```
 core and contribs in /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10/lib/sbcl/

Documentation:
 man /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10/share/man/man1/sbcl.1
post-installation fixup
gzipping man pages under /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10/lib  /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10/bin
patching script interpreter paths in /nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10
/nix/store/fx5bynmry170s05anm7l8qlzh2l4acv0-sbcl-1.4.10
```
