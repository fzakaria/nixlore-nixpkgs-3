From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sat, 11 Aug 2018 20:15:45 +0000
Message-ID: <44186.c412299041@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-412299041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=725d2bc9-8fcd-45b6-a22e-869e6e0097b8)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/49rx59pw2ivgcrganzw2a135zanj4zym-SystemVersion.plist.drv'...
building '/nix/store/2f9x6vj3gv3kfi223306j95zdphvcsl3-ToolchainInfo.plist.drv'...
building '/nix/store/730sndkbnwhwzwwqv2xi3p98h9njkxvy-version.plist.drv'...
building '/nix/store/00z3932gkdzgv7xwxq4ap40j9nna8d70-SDKs.drv'...
building '/nix/store/nl30gxc339flnl5mjd6gjkz6x9z1l7z0-Toolchains.drv'...
building '/nix/store/05wrdg93kksmj3qv4gyiggnkix8vc2c3-Platforms.drv'...
building '/nix/store/pj2zn389w60z1m2w5g62az0why9xqwmi-xcrun.drv'...
building '/nix/store/bx7q2k3wzjvdpf5yz3jwsrvip2j2mdj5-xcodebuild-0.1.2-pre.drv'...
patching script interpreter paths in /nix/store/c5ys602pcc2g2jx0v7k14x410bzspz3q-xcodebuild-0.1.2-pre
/nix/store/c5ys602pcc2g2jx0v7k14x410bzspz3q-xcodebuild-0.1.2-pre
```
