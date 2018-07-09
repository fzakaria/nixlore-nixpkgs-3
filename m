From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 21:31:22 +0000
Message-ID: <43256.c403627050@nixpkgs.nixlore.dev>
In-Reply-To: <43256@nixpkgs.nixlore.dev>
References: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256#issuecomment-403627050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43256&attempt_id=f0d5db4f-c2db-4020-a78d-4480faf952d3)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/kbcmr54pn9divdpags6lwwcl3jp3anpb-Toolchains.drv'...
building '/nix/store/syrd7q813vxnwrzw3mdg37wqjr6dl9al-Platforms.drv'...
building '/nix/store/iamrgdx9l7ldabhw952jld2ca4zlxcn8-xcrun.drv'...
building '/nix/store/qk7k31qa07rj5kng5c5dd8pb214zbxn2-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre/bin/xcode-select: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre/bin/xcrun: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre...
/nix/store/i5kls4ym31b6qrgf1c9ars5d0f117ylg-xcodebuild-0.1.2-pre
```
