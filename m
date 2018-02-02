From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Fri, 02 Feb 2018 10:18:06 +0000
Message-ID: <34473.c362545906@nixpkgs.nixlore.dev>
In-Reply-To: <34473@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#issuecomment-362545906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34473&attempt_id=none)

Partial log (click to expand)
```
Successfully installed canopen-0.5.1
/build/canopen-0.5.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4hcpabbng74g0qdd4aw8gm2d79sqsabb-python3.6-canopen-0.5.1
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hcpabbng74g0qdd4aw8gm2d79sqsabb-python3.6-canopen-0.5.1/lib
patching script interpreter paths in /nix/store/4hcpabbng74g0qdd4aw8gm2d79sqsabb-python3.6-canopen-0.5.1
checking for references to /build in /nix/store/4hcpabbng74g0qdd4aw8gm2d79sqsabb-python3.6-canopen-0.5.1...
/nix/store/7wxnh9nhq84icajdn25d5v0xgdb4a15v-python2.7-canopen-0.5.1
/nix/store/4hcpabbng74g0qdd4aw8gm2d79sqsabb-python3.6-canopen-0.5.1
```
