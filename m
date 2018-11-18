From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.6.0 -> 1.6.2
Date: Sun, 18 Nov 2018 07:56:52 +0000
Message-ID: <50552.c439674560@nixpkgs.nixlore.dev>
In-Reply-To: <50552@nixpkgs.nixlore.dev>
References: <50552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50552#issuecomment-439674560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50552&attempt_id=39e4d3ed-800e-4976-bdf0-46121b5e7650)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2
gzipping man pages under /nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2/bin
patching script interpreter paths in /nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2
/nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/841x4b8xkshlj4wlwf28y08kqn1hia04-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2...
/nix/store/vhylisi4920rkmhrxgr13mr8p00nxjdk-twa-1.6.2
```
