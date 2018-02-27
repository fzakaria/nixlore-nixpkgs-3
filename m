From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Tue, 27 Feb 2018 03:17:48 +0000
Message-ID: <35712.c368733579@nixpkgs.nixlore.dev>
In-Reply-To: <35712@nixpkgs.nixlore.dev>
References: <35712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35712#issuecomment-368733579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35712&attempt_id=c0831bbd-fca8-4bc3-896a-7ba84a6e5bb2)

Partial log (click to expand)
```
shrinking /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/bin/fisql
shrinking /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/lib/libct.so.4.0.0
shrinking /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/lib/libsybdb.so.5.1.0
gzipping man pages under /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/lib  /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/bin 
patching script interpreter paths in /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80
/nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-freetds-1.00.80.drv-0 in /nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80...
/nix/store/ss0qlmmr3wx5xbwq3rzzydc0qh3swazw-freetds-1.00.80
```
