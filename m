From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.16 -> 3.3.19
Date: Sat, 10 Nov 2018 19:13:40 +0000
Message-ID: <50202.c437612529@nixpkgs.nixlore.dev>
In-Reply-To: <50202@nixpkgs.nixlore.dev>
References: <50202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50202#issuecomment-437612529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50202&attempt_id=6cb2d625-30b6-42ff-bfcc-5325da872e36)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/bin/arangoexport
shrinking /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/bin/arangodump
shrinking /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/bin/arangobench
gzipping man pages under /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/bin  /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/sbin
patching script interpreter paths in /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19
checking for references to /build in /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19...
moving /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/sbin/* to /nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19/bin
/nix/store/2v9wn16q2xy6v0nfi6s1ldzpp3g11w1m-arangodb-3.3.19
```
