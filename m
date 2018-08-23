From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:55:16 +0000
Message-ID: <45521.c415597171@nixpkgs.nixlore.dev>
In-Reply-To: <45521@nixpkgs.nixlore.dev>
References: <45521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45521#issuecomment-415597171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45521&attempt_id=5ef2dc35-f0d8-49a8-8dcd-6fdf2379dcff)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/lib/libsamplv1_ui.so.0.9.2
shrinking /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/lib/libsamplv1.so.0.9.2
gzipping man pages under /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/lib  /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2/bin
patching script interpreter paths in /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2
checking for references to /build in /nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2...
postPatchMkspecs
/nix/store/cgjs591a46j0nn0zqwswsfw3vw93h8qv-samplv1-0.9.2
```
