From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: 009 -> 010
Date: Thu, 17 May 2018 07:00:14 +0000
Message-ID: <40635.c389765329@nixpkgs.nixlore.dev>
In-Reply-To: <40635@nixpkgs.nixlore.dev>
References: <40635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40635#issuecomment-389765329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40635&attempt_id=6aad0863-2377-4ca5-af07-a8b16e8accaa)

Attempted: usbutils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010
shrinking /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010/bin/lsusb
shrinking /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010/bin/usbhid-dump
gzipping man pages under /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010/bin
patching script interpreter paths in /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010
/nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010/bin/usb-devices: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010...
/nix/store/wgq4wwb9dxnhkbih9jscikf2lxhdvbkl-usbutils-010
```
