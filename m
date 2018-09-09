From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: fix darwin build
Date: Sun, 09 Sep 2018 13:58:00 +0000
Message-ID: <46422.c419717770@nixpkgs.nixlore.dev>
In-Reply-To: <46422@nixpkgs.nixlore.dev>
References: <46422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46422#issuecomment-419717770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46422&attempt_id=59e70311-44d0-44d1-b4cc-bff1e800126d)

Attempted: bullet

Partial log (click to expand)
```
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletXmlWorldImporter.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libConvexDecomposition.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libHACD.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBullet3Collision.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletDynamics.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletFileLoader.so.2.87
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib
patching script interpreter paths in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87
checking for references to /build in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87...
```
