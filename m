From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: 009 -> 010
Date: Thu, 17 May 2018 07:56:02 +0000
Message-ID: <40635.c389778651@nixpkgs.nixlore.dev>
In-Reply-To: <40635@nixpkgs.nixlore.dev>
References: <40635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40635#issuecomment-389778651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40635&attempt_id=234b2201-33d5-4eca-9138-b38968b91ad0)

Attempted: usbutils

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010
shrinking /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010/bin/lsusb
shrinking /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010/bin/usbhid-dump
gzipping man pages under /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010/bin
patching script interpreter paths in /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010
/nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010/bin/usb-devices: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010...
/nix/store/ml35ja0zd41brxyfvxq7bx2mahyqxi1l-usbutils-010
```
