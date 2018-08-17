From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Fri, 17 Aug 2018 09:00:20 +0000
Message-ID: <45218.c413803354@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-413803354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=d148c236-873d-48c5-8f03-dd47dcf0b39c)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/sbin/nstat
shrinking /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/sbin/tc
shrinking /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/sbin/rtmon
gzipping man pages under /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/lib  /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0
checking for references to /build in /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0...
moving /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/sbin/* to /nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0/bin
/nix/store/jwcfqbi2kzr9is2fy9k7gdxw7yncklr3-iproute2-4.18.0
```
