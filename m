From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.2 -> 1.20.3
Date: Tue, 19 Jun 2018 12:22:29 +0000
Message-ID: <42226.c398379589@nixpkgs.nixlore.dev>
In-Reply-To: <42226@nixpkgs.nixlore.dev>
References: <42226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42226#issuecomment-398379589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42226&attempt_id=36723852-15b9-41a1-91b5-db1b60f2a368)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
shrinking /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/lib/libmate-slab.so.0.0.0
shrinking /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/lib/window-manager-settings/libmarco.so
shrinking /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/lib/libmate-window-settings.so.1.0.0
gzipping man pages under /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/lib  /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/bin  /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/sbin
patching script interpreter paths in /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3
checking for references to /build in /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3...
moving /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/sbin/* to /nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3/bin
/nix/store/h11xlmbpa5zlc8gghjlc6mx2qzdam0kz-mate-control-center-1.20.3
```
