From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-git: init at 20180602
Date: Tue, 28 Aug 2018 19:34:59 +0000
Message-ID: <45716.c416713156@nixpkgs.nixlore.dev>
In-Reply-To: <45716@nixpkgs.nixlore.dev>
References: <45716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45716#issuecomment-416713156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45716&attempt_id=843a4c4c-18ce-4946-9709-c51095015976)

Attempted: dwm-git

Partial log (click to expand)
```
chmod 755 /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/bin/dwm
mkdir -p /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/share/man/man1
sed "s/VERSION/6.1/g" < dwm.1 > /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/share/man/man1/dwm.1
chmod 644 /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/share/man/man1/dwm.1
post-installation fixup
gzipping man pages under /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602/bin
patching script interpreter paths in /nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602
/nix/store/c1cgx008xdwd24bim0ch0pj95kh6waqw-dwm-git-20180602
```
