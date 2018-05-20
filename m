From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.15 -> 0.02.16
Date: Sun, 20 May 2018 21:33:15 +0000
Message-ID: <40837.c390514526@nixpkgs.nixlore.dev>
In-Reply-To: <40837@nixpkgs.nixlore.dev>
References: <40837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40837#issuecomment-390514526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40837&attempt_id=1b72102d-0e3b-42ac-9eb2-778d128da4d5)

Attempted: powerstat

Partial log (click to expand)
```
cp powerstat.8.gz /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16
shrinking /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16/bin/powerstat
gzipping man pages under /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16/bin
patching script interpreter paths in /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16
checking for references to /build in /nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16...
/nix/store/l0w677jji9745f7hl0xrlqiaw2d0z6d1-powerstat-0.02.16
```
