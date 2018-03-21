From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86_input_wacom: 0.35.0 -> 0.36.0
Date: Wed, 21 Mar 2018 23:33:00 +0000
Message-ID: <37567.c375129893@nixpkgs.nixlore.dev>
In-Reply-To: <37567@nixpkgs.nixlore.dev>
References: <37567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37567#issuecomment-375129893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37567&attempt_id=449a8ee0-9a93-4dbf-8427-01c4bac38130)

Attempted: xf86_input_wacom

Partial log (click to expand)
```
shrinking /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/bin/isdv4-serial-inputattach
shrinking /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/bin/isdv4-serial-debugger
shrinking /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/bin/xsetwacom
shrinking /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/lib/xorg/modules/input/wacom_drv.so
gzipping man pages under /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/lib  /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0/bin
patching script interpreter paths in /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0
checking for references to /build in /nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0...
/nix/store/z3zg7qxwi16ghm0c6pi9j6q20m240235-xf86-input-wacom-0.36.0
```
