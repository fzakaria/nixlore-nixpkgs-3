From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.25 -> 1.27
Date: Fri, 09 Mar 2018 01:00:34 +0000
Message-ID: <36588.c371677906@nixpkgs.nixlore.dev>
In-Reply-To: <36588@nixpkgs.nixlore.dev>
References: <36588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36588#issuecomment-371677906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36588&attempt_id=7d4d47dd-27bf-4d6d-95cf-f1cbcda8212d)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gtk-doc-1.27'
make[1]: Leaving directory '/build/gtk-doc-1.27'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27/lib  /nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27/bin
patching script interpreter paths in /nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27
/nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27/bin/gtkdocize: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27...
/nix/store/fvp5ihgkp44bj5k2pf4pqfw556xgqj39-gtk-doc-1.27
```
