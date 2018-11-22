From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libmr: init at 0.1.9
Date: Thu, 22 Nov 2018 15:14:05 +0000
Message-ID: <49824.c441059148@nixpkgs.nixlore.dev>
In-Reply-To: <49824@nixpkgs.nixlore.dev>
References: <49824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49824#issuecomment-441059148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49824&attempt_id=97f03d7c-0c86-4f63-acb4-9f034c48ffe2)

Attempted: pythonPackages.libmr, python3Packages.libmr

Partial log (click to expand)
```
/build/libmr-0.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9
shrinking /nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9/lib/python3.7/site-packages/libmr.cpython-37m-x86_64-linux-gnu.so
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9/lib
patching script interpreter paths in /nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9
checking for references to /build in /nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9...
/nix/store/j4xr2pgkvafgjab3cyk2rdckzqqb37s4-python2.7-libmr-0.1.9
/nix/store/vds78rpi4brd787vfcwp5mxc82zajhrj-python3.7-libmr-0.1.9
```
