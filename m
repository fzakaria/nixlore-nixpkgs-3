From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: 1.0 -> 1.1.2
Date: Tue, 07 Aug 2018 22:39:00 +0000
Message-ID: <44641.c411225501@nixpkgs.nixlore.dev>
In-Reply-To: <44641@nixpkgs.nixlore.dev>
References: <44641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44641#issuecomment-411225501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44641&attempt_id=fcd9aa3a-f212-4797-9567-5f6ab9528d26)

Attempted: light

Partial log (click to expand)
```
help2man -h -h -v -V -N ./light | gzip - > light.1.gz
moving /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2/man to /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2
shrinking /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2/bin/light
gzipping man pages under /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2/bin
patching script interpreter paths in /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2
checking for references to /build in /nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2...
/nix/store/07hcrjhk9dbm0gv10jdln311gif4h64s-light-1.1.2
```
