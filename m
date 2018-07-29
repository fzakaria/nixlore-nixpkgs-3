From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 04:32:53 +0000
Message-ID: <44186.c408651325@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-408651325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=812a014b-4381-4e59-bf83-165fecd06081)

Attempted: libuv, xcbuild

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.objc4

Partial log (click to expand)
```
building '/nix/store/p5z6pzchksyg71vb0s6s67s7131sn6nh-xcrun.drv'...
copying path '/nix/store/gdjasgil4na1fs4ygq4lc7q9lwjsi9x8-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/2qis35nlk99gp830171xp192vzc2z919-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
building '/nix/store/rks6y8y3jdq7s38b5hqs7ds3ls4f78c3-Toolchains.drv'...
building '/nix/store/qbcsqnazc6rsq75y1mqdi5q586j78j4x-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/pdrvsb548nzidak1g0c9ay91dai2h2wx-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/pdrvsb548nzidak1g0c9ay91dai2h2wx-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/pdrvsb548nzidak1g0c9ay91dai2h2wx-xcodebuild-0.1.2-pre...
/nix/store/4ixyv8h34iw1kbb41lgpqq3xs2ap35hy-libuv-1.21.0
/nix/store/pdrvsb548nzidak1g0c9ay91dai2h2wx-xcodebuild-0.1.2-pre
```
