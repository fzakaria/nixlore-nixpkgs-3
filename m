From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsepol,libselinux: fix i686 build
Date: Tue, 27 Mar 2018 17:37:30 +0000
Message-ID: <37922.c376611149@nixpkgs.nixlore.dev>
In-Reply-To: <37922@nixpkgs.nixlore.dev>
References: <37922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37922#issuecomment-376611149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37922&attempt_id=bf5a8ac0-fef4-4b31-b4b1-01be82ec9ed8)

Attempted: libselinux, libsepol

Partial log (click to expand)
```
shrinking /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/lib/python2.7/site-packages/selinux/audit2why.so
shrinking /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/lib/libselinux.so.1
gzipping man pages under /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/lib  /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/sbin
patching script interpreter paths in /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7
checking for references to /build in /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7...
moving /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/sbin/* to /nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7/bin
/nix/store/szsnpanrmw7jdjqs3sqc7wsppccgx9jw-libselinux-2.7
/nix/store/zd21yvl4wbz8hkghp7vfin9nwj3glcrd-libsepol-2.7
```
