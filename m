From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: 2.0.0 -> 3.0.0
Date: Wed, 04 Jul 2018 06:29:04 +0000
Message-ID: <42996.c402376909@nixpkgs.nixlore.dev>
In-Reply-To: <42996@nixpkgs.nixlore.dev>
References: <42996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42996#issuecomment-402376909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42996&attempt_id=99bdd565-4b55-452e-bea2-5c43d676e293)

Attempted: libnfs

Partial log (click to expand)
```
shrinking /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/bin/nfs-cp
shrinking /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/bin/nfs-ls
shrinking /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/bin/nfs-cat
shrinking /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/lib/libnfs.so.12.0.0
gzipping man pages under /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/lib  /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0/bin
patching script interpreter paths in /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0
checking for references to /build in /nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0...
/nix/store/krymii54spwj00ym47y7zmmybxsgxc5r-libnfs-3.0.0
```
