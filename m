From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.5 -> 3.3.7
Date: Fri, 20 Apr 2018 20:07:36 +0000
Message-ID: <39277.c383207981@nixpkgs.nixlore.dev>
In-Reply-To: <39277@nixpkgs.nixlore.dev>
References: <39277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39277#issuecomment-383207981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39277&attempt_id=86207933-7f02-4825-8e28-ae558831b08b)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/bin/arangoexport
shrinking /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/bin/arangodump
shrinking /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/bin/arangobench
gzipping man pages under /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/bin  /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/sbin
patching script interpreter paths in /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7
checking for references to /build in /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7...
moving /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/sbin/* to /nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7/bin
/nix/store/ik2mgb45cl6zvd63ibil7lqjkvcqmsvc-arangodb-3.3.7
```
