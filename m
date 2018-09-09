From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: fix darwin build
Date: Sun, 09 Sep 2018 14:17:06 +0000
Message-ID: <46422.c419718966@nixpkgs.nixlore.dev>
In-Reply-To: <46422@nixpkgs.nixlore.dev>
References: <46422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46422#issuecomment-419718966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46422&attempt_id=d1240d0e-7a2f-474c-ac15-75deac8d46b5)

Attempted: bullet

Partial log (click to expand)
```
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletRobotics.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletWorldImporter.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBullet3Dynamics.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBullet3Common.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletSoftBody.so.2.87
shrinking /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib/libBulletXmlWorldImporter.so.2.87
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87/lib
patching script interpreter paths in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87
checking for references to /build in /nix/store/cvi477nbp2i3nlz730ijr2qqrallbkwr-bullet-2.87...
```
