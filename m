From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: fix darwin build
Date: Sun, 09 Sep 2018 13:50:07 +0000
Message-ID: <46422.c419717267@nixpkgs.nixlore.dev>
In-Reply-To: <46422@nixpkgs.nixlore.dev>
References: <46422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46422#issuecomment-419717267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46422&attempt_id=856f25a1-1ee2-401f-bbb8-65dba35d5579)

Attempted: bullet

Partial log (click to expand)
```
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libConvexDecomposition.so.2.87
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libBulletWorldImporter.so.2.87
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libBulletXmlWorldImporter.so.2.87
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libBulletFileLoader.so.2.87
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libBulletRobotics.so.2.87
shrinking /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib/libBulletInverseDynamicsUtils.so.2.87
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87/lib
patching script interpreter paths in /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87
checking for references to /build in /nix/store/yx5q4q70hgg1pmb8nrs1wfm4m8v0pqfs-bullet-2.87...
```
