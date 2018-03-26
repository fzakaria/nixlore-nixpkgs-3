From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Mon, 26 Mar 2018 00:33:10 +0000
Message-ID: <37654.c376016724@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-376016724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37654&attempt_id=1658d20e-f50d-42a7-8960-4e268bc68f6e)

Attempted: jfbview

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5
shrinking /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5/bin/jpdfgrep
shrinking /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5/bin/jpdfcat
shrinking /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5/bin/jfbview
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5/bin
patching script interpreter paths in /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5
checking for references to /build in /nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5...
/nix/store/n5hl8sdmk5zs8f7wk2k7v2va7xim2dcl-jfbview-0.5.5
```
