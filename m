From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 15:47:02 +0000
Message-ID: <43256.c403525597@nixpkgs.nixlore.dev>
In-Reply-To: <43256@nixpkgs.nixlore.dev>
References: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256#issuecomment-403525597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43256&attempt_id=1f9756cb-f574-4ea0-937d-71c156c7d4f7)

Attempted: xcbuild

Partial log (click to expand)
```
building path(s) ‘/nix/store/hnay13k4djxn30lyaccfm7yqqw5zmadc-xcode-select’
building path(s) ‘/nix/store/fqf6lvx1n2xfvjjwcrsfn5jqnsw11bdh-Platforms’
building path(s) ‘/nix/store/iivsi2ak9wi6p0i3awrf011rc7kxvwk2-xcrun’
building path(s) ‘/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre’
shrinking RPATHs of ELF executables and libraries in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre/bin/xcrun: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre/bin/xcode-select: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-xcodebuild-0.1.2-pre.drv-0 in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre...
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
```
