From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Mon, 08 Oct 2018 19:59:55 +0000
Message-ID: <47732.c427960691@nixpkgs.nixlore.dev>
In-Reply-To: <47732@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#issuecomment-427960691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47732&attempt_id=8ac2a6db-5ab0-45b5-b67f-033ff9da9d83)

Attempted: opensm

Partial log (click to expand)
```
shrinking /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/sbin/opensm
shrinking /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/sbin/osmtest
gzipping man pages under /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/lib  /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/sbin
patching script interpreter paths in /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21
/nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/etc/init.d/opensmd: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21...
moving /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/sbin/* to /nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21/bin
/nix/store/304m5agfr9971g1zp69kkgz1sjkk0yx9-opensm-3.3.21
```
