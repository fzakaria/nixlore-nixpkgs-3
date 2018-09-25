From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.15.12 -> 1.15.14
Date: Tue, 25 Sep 2018 19:59:34 +0000
Message-ID: <47327.c424480713@nixpkgs.nixlore.dev>
In-Reply-To: <47327@nixpkgs.nixlore.dev>
References: <47327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47327#issuecomment-424480713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47327&attempt_id=140744ac-838b-4c32-9169-6cab129dfb86)

Attempted: cairo

Partial log (click to expand)
```
strip is /nix/store/4qx2jpl52la63ymbbizrgpbm9wgrz478-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ig556giv23m6hywv3hcaxcmjp0aa01z0-cairo-1.15.14-dev/lib  /nix/store/ig556giv23m6hywv3hcaxcmjp0aa01z0-cairo-1.15.14-dev/bin
patching script interpreter paths in /nix/store/ig556giv23m6hywv3hcaxcmjp0aa01z0-cairo-1.15.14-dev
/nix/store/ig556giv23m6hywv3hcaxcmjp0aa01z0-cairo-1.15.14-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/bak1g3pk8n1c79fpb1lqhg81fzx1p54s-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ig556giv23m6hywv3hcaxcmjp0aa01z0-cairo-1.15.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xcba7xl5skzqv2v3fzd39aqly7z4lmg0-cairo-1.15.14-devdoc
strip is /nix/store/4qx2jpl52la63ymbbizrgpbm9wgrz478-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xcba7xl5skzqv2v3fzd39aqly7z4lmg0-cairo-1.15.14-devdoc
checking for references to /build in /nix/store/xcba7xl5skzqv2v3fzd39aqly7z4lmg0-cairo-1.15.14-devdoc...
/nix/store/yx0860kdl3jkc4lf1jcnba2j3nv8r2mq-cairo-1.15.14
```
