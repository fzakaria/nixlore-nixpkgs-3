From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.2.10 -> 1.2.12
Date: Wed, 08 Aug 2018 04:18:06 +0000
Message-ID: <44664.c411279417@nixpkgs.nixlore.dev>
In-Reply-To: <44664@nixpkgs.nixlore.dev>
References: <44664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44664#issuecomment-411279417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44664&attempt_id=7f7d5ae0-ee7a-4ff3-bf20-b00bb6ad77e2)

Attempted: zerotierone

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzj1v4plyg7dr2sc41ydq784j8bgy185-zerotierone-1.2.12/bin
patching script interpreter paths in /nix/store/zzj1v4plyg7dr2sc41ydq784j8bgy185-zerotierone-1.2.12
checking for references to /build in /nix/store/zzj1v4plyg7dr2sc41ydq784j8bgy185-zerotierone-1.2.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/bs35q49bsmhz5svjaljd4cigyjrwmdv2-zerotierone-1.2.12-man
gzipping man pages under /nix/store/bs35q49bsmhz5svjaljd4cigyjrwmdv2-zerotierone-1.2.12-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bs35q49bsmhz5svjaljd4cigyjrwmdv2-zerotierone-1.2.12-man
checking for references to /build in /nix/store/bs35q49bsmhz5svjaljd4cigyjrwmdv2-zerotierone-1.2.12-man...
/nix/store/zzj1v4plyg7dr2sc41ydq784j8bgy185-zerotierone-1.2.12
```
