From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] lxd 3.0.0 -> 3.0.2
Date: Sat, 10 Nov 2018 02:12:36 +0000
Message-ID: <49491.c437550197@nixpkgs.nixlore.dev>
In-Reply-To: <49491@nixpkgs.nixlore.dev>
References: <49491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49491#issuecomment-437550197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49491&attempt_id=620c5bd6-f9f6-4cdd-b182-984c336794a4)

Attempted: sqlite-replication, dqlite, lxd

Partial log (click to expand)
```
shrinking /nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin/bin/lxd-benchmark
shrinking /nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin/bin/.lxd-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin/bin
patching script interpreter paths in /nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin
checking for references to /build in /nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/kgp60mz74fn047nc32viqssgm8zq3kr2-sqlite-3.24.0+replication3-bin
/nix/store/n8ppb7isskr014jg9a57bybrhzy6wxvb-dqlite-0.2.4
/nix/store/1y1y3hlic0f9azjcrwgv5l6g1abzid83-lxd-3.0.2-bin
```
