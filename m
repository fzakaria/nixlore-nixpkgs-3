From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180904 -> 0.0.20180918
Date: Thu, 20 Sep 2018 05:53:30 +0000
Message-ID: <46933.c423048744@nixpkgs.nixlore.dev>
In-Reply-To: <46933@nixpkgs.nixlore.dev>
References: <46933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46933#issuecomment-423048744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46933&attempt_id=a6fb6219-d0e4-4b20-85e1-a4969395434a)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918//lib/systemd'
install: creating directory '/nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918/lib  /nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918/bin
patching script interpreter paths in /nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918
/nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/jcws9jzzmbc7gwwqpr5k59vcpgqqdzqx-wireguard-tools-0.0.20180918
```
