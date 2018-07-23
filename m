From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.10.1
Date: Mon, 23 Jul 2018 20:01:46 +0000
Message-ID: <44026.c407182589@nixpkgs.nixlore.dev>
In-Reply-To: <44026@nixpkgs.nixlore.dev>
References: <44026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44026#issuecomment-407182589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44026&attempt_id=3ec6e81b-dd82-4ba0-b74a-fb9a5b490d7a)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/bin/mutt
gzipping man pages under /nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1
/nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl -w"
/nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1...
/nix/store/r19s11x2q7cgv3pnw8zjvy3n9mizjv36-mutt-1.10.1
```
