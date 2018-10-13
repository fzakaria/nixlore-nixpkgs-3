From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_rpi, rasperrypifw, raspberrypi-tools: update to latest versions
Date: Sat, 13 Oct 2018 19:11:47 +0000
Message-ID: <48028.c429567648@nixpkgs.nixlore.dev>
In-Reply-To: <48028@nixpkgs.nixlore.dev>
References: <48028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48028#issuecomment-429567648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48028&attempt_id=5ec8df1f-80ad-49b1-a708-ea51f3aae9d7)

Attempted: raspberrypifw, raspberrypi-tools

Partial log (click to expand)
```
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ysqdvym9gjklj60jlrman1m53ap94ybb-raspberrypi-firmware-1.20180919
checking for references to /build in /nix/store/ysqdvym9gjklj60jlrman1m53ap94ybb-raspberrypi-firmware-1.20180919...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/ysqdvym9gjklj60jlrman1m53ap94ybb-raspberrypi-firmware-1.20180919
/nix/store/vmhs57qhza6109w938fbg6h3hga09pc3-raspberrypi-tools-2018-10-03
```
