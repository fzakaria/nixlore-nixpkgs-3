From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sat, 08 Sep 2018 22:23:45 +0000
Message-ID: <46401.c419676702@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-419676702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46401&attempt_id=d0b6f87b-f21e-4813-b6b8-bc9db4d1b839)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5
shrinking /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/sbin/rpcbind
shrinking /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/bin/rpcinfo
gzipping man pages under /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/bin  /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5
checking for references to /build in /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5...
moving /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/sbin/* to /nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5/bin
/nix/store/p0cag9qffvlh1dnj2c7m4jygscbyl5mc-rpcbind-1.2.5
```
