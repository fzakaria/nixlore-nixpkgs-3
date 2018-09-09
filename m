From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: fix darwin build
Date: Sun, 09 Sep 2018 13:49:55 +0000
Message-ID: <46422.c419717252@nixpkgs.nixlore.dev>
In-Reply-To: <46422@nixpkgs.nixlore.dev>
References: <46422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46422#issuecomment-419717252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46422&attempt_id=3f6fd2d5-a912-48e9-9799-8b7a26835273)

Attempted: bullet

Partial log (click to expand)
```
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBullet2FileLoader.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBullet3Collision.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBullet3Geometry.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBulletInverseDynamicsUtils.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libLinearMath.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBulletSoftBody.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBulletFileLoader.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libGIMPACTUtils.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBulletXmlWorldImporter.2.87.dylib: fixing dylib
/nix/store/ajybgzqz9yqdr0ddcb41wm9j9qvnv7ni-bullet-2.87/lib/libBulletCollision.2.87.dylib: fixing dylib
```
