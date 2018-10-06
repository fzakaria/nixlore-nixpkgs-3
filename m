From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: add libxml2 to build
Date: Sat, 06 Oct 2018 17:37:40 +0000
Message-ID: <47972.c427592735@nixpkgs.nixlore.dev>
In-Reply-To: <47972@nixpkgs.nixlore.dev>
References: <47972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47972#issuecomment-427592735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47972&attempt_id=01aa1b31-77e9-4375-ac96-a0a14bca0510)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gdalsrsinfo
shrinking /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gdalinfo
shrinking /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gnmanalyse
shrinking /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gdal_rasterize
shrinking /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gdallocationinfo
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/lib  /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2
/nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zsfwjakhhqxps96cdywxv37p71pc0bp8-gdal-2.3.2...
```
