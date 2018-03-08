From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwidget: 1.9.10 -> 1.9.12
Date: Thu, 08 Mar 2018 15:34:15 +0000
Message-ID: <36484.c371523249@nixpkgs.nixlore.dev>
In-Reply-To: <36484@nixpkgs.nixlore.dev>
References: <36484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36484#issuecomment-371523249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36484&attempt_id=5c8ed537-56e1-4b45-810f-f8b10bf57655)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p6lczrrfsklrdr3nhb0j31l2h5sc7k91-bwidget-1.9.12
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6lczrrfsklrdr3nhb0j31l2h5sc7k91-bwidget-1.9.12/lib
patching script interpreter paths in /nix/store/p6lczrrfsklrdr3nhb0j31l2h5sc7k91-bwidget-1.9.12
checking for references to /build in /nix/store/p6lczrrfsklrdr3nhb0j31l2h5sc7k91-bwidget-1.9.12...
/nix/store/p6lczrrfsklrdr3nhb0j31l2h5sc7k91-bwidget-1.9.12
```
