From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 23:35:51 +0000
Message-ID: <36237.c370188564@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370188564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36237&attempt_id=fbf2c93b-7989-48fc-a6a9-cbc88a62dd94)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1
shrinking /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1/bin/.retroarch-wrapped
gzipping man pages under /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1/bin
patching script interpreter paths in /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1
checking for references to /build in /nix/store/zwhwpkincjgy6i2l40c2z51z6y5zws3b-retroarch-bare-1.7.1...
building '/nix/store/jl7gj3mab13s9s5ihwbj3mqff2vvlwpr-retroarch-1.7.1.drv'...
/nix/store/hhq692hcgrc4qlymdh4l89z225z0zqkx-retroarch-1.7.1
```
