From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.14.0 -> 1.15.0
Date: Wed, 31 Oct 2018 20:47:07 +0000
Message-ID: <49548.c434841924@nixpkgs.nixlore.dev>
In-Reply-To: <49548@nixpkgs.nixlore.dev>
References: <49548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49548#issuecomment-434841924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49548&attempt_id=7c304908-c7f8-4307-84bd-77a9752f201b)

Attempted: c-ares

Partial log (click to expand)
```
[180/180] Link: Build/CoreFoundation/libCoreFoundation.dylib
ld: warning: directory not found for option '-L../bootstrap/x86_64-apple-darwin/usr/lib'
ld: warning: undefined base symbol '__TMC15SwiftFoundation19_NSCFConstantString' for alias '___CFConstantStringClassReference'
installing
post-installation fixup
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/jidd9w9lx7h1wxaz5gshlz052f77jg70-swift-corefoundation
cannot build derivation '/nix/store/hcr5iaanrbzja81357km6kh2xg44q6a9-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ir93i6y6k6vwvagdh2l3lpi3igk119lk-c-ares-1.15.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ir93i6y6k6vwvagdh2l3lpi3igk119lk-c-ares-1.15.0.drv' failed
```
