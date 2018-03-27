From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsepol,libselinux: fix i686 build
Date: Tue, 27 Mar 2018 17:36:15 +0000
Message-ID: <37922.c376610761@nixpkgs.nixlore.dev>
In-Reply-To: <37922@nixpkgs.nixlore.dev>
References: <37922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37922#issuecomment-376610761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37922&attempt_id=94d89730-a297-4e9b-847e-64731008f02f)

Attempted: libselinux, libsepol

Partial log (click to expand)
```
shrinking /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/lib/python2.7/site-packages/selinux/audit2why.so
shrinking /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/lib/libselinux.so.1
gzipping man pages under /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/lib  /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/sbin
patching script interpreter paths in /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7
checking for references to /build in /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7...
moving /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/sbin/* to /nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7/bin
/nix/store/ryzfp0cscdfz6hsl8gf7cvzcdwhdhi9f-libselinux-2.7
/nix/store/n0wwi5ihmsidca5s5pmykb45kar2pg0c-libsepol-2.7
```
