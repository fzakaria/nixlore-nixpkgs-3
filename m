From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 10 Mar 2018 11:37:54 +0000
Message-ID: <36745.c372023341@nixpkgs.nixlore.dev>
In-Reply-To: <36745@nixpkgs.nixlore.dev>
References: <36745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36745#issuecomment-372023341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36745&attempt_id=1bcd9d52-bd73-48aa-a07f-7327260a378b)

Partial log (click to expand)
```
shrinking /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/bin/keepassxc
shrinking /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/lib  /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1/bin 
patching script interpreter paths in /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1
checking for references to /tmp/nix-build-keepassxc-2.3.1.drv-0 in /nix/store/nbh3p7ff2mmlzmn47skx2dvwqnfbdcj8-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```
