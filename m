From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard-config: enable xkb rules symlink
Date: Thu, 17 May 2018 02:14:34 +0000
Message-ID: <40625.c389722556@nixpkgs.nixlore.dev>
In-Reply-To: <40625@nixpkgs.nixlore.dev>
References: <40625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40625#issuecomment-389722556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40625&attempt_id=819370cc-3609-4f35-87f0-77a037b46d34)

Attempted: xkeyboard_config

Partial log (click to expand)
```
make[2]: Leaving directory '/build/xkeyboard-config-2.22'
make[1]: Leaving directory '/build/xkeyboard-config-2.22'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zxp54kj7n0y1hp5rkhd1ck7his5yvyv5-xkeyboard-config-2.22
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zxp54kj7n0y1hp5rkhd1ck7his5yvyv5-xkeyboard-config-2.22/lib
patching script interpreter paths in /nix/store/zxp54kj7n0y1hp5rkhd1ck7his5yvyv5-xkeyboard-config-2.22
checking for references to /build in /nix/store/zxp54kj7n0y1hp5rkhd1ck7his5yvyv5-xkeyboard-config-2.22...
/nix/store/zxp54kj7n0y1hp5rkhd1ck7his5yvyv5-xkeyboard-config-2.22
```
