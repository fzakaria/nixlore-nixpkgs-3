From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.18 -> 2.19
Date: Fri, 17 Aug 2018 06:20:34 +0000
Message-ID: <45193.c413769374@nixpkgs.nixlore.dev>
In-Reply-To: <45193@nixpkgs.nixlore.dev>
References: <45193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45193#issuecomment-413769374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45193&attempt_id=4f63b9a6-09a0-4a85-9369-2ec2a483d1bb)

Attempted: libblockdev

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x0b6mh5bnbc3ziyrd5wd5mq5m3lshrp5-libblockdev-2.19-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0b6mh5bnbc3ziyrd5wd5mq5m3lshrp5-libblockdev-2.19-dev/lib
patching script interpreter paths in /nix/store/x0b6mh5bnbc3ziyrd5wd5mq5m3lshrp5-libblockdev-2.19-dev
checking for references to /build in /nix/store/x0b6mh5bnbc3ziyrd5wd5mq5m3lshrp5-libblockdev-2.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/k7gl330sym2hvpvvq2pmk23a8sfscilc-libblockdev-2.19-devdoc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k7gl330sym2hvpvvq2pmk23a8sfscilc-libblockdev-2.19-devdoc
checking for references to /build in /nix/store/k7gl330sym2hvpvvq2pmk23a8sfscilc-libblockdev-2.19-devdoc...
/nix/store/72cfx0bz37w6ra3sxscdxdlhiyzb4vxm-libblockdev-2.19
```
