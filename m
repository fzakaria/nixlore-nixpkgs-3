From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 05:39:17 +0000
Message-ID: <37662.c375550875@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375550875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=fa9316b3-d06c-4cad-a74b-074a118856c3)

Attempted: transcode, gstreamer

Partial log (click to expand)
```
shrinking /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/lib/transcode/export_jpg.so
shrinking /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/lib/transcode/export_divx5.so
shrinking /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/lib/transcode/export_ac3.so
gzipping man pages under /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/lib  /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7/bin
patching script interpreter paths in /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7
checking for references to /build in /nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7...
/nix/store/y68i0z3y2gb2jg6in3vn2kwhm75cpr25-transcode-1.1.7
/nix/store/7whvnv2m8kmir1s42090hqh70wh2hdy9-gstreamer-0.10.36
```
