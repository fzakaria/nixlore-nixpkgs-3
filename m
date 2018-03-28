From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Wed, 28 Mar 2018 00:39:50 +0000
Message-ID: <37930.c376721083@nixpkgs.nixlore.dev>
In-Reply-To: <37930@nixpkgs.nixlore.dev>
References: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930#issuecomment-376721083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37930&attempt_id=3942bae0-7ac6-4084-986c-c6324fe73b29)

Attempted: firmwareLinuxNonfree

Partial log (click to expand)
```
build flags: SHELL=/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash
make: Nothing to be done for 'all'.
installing
install flags: install SHELL=/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash DESTDIR=\$\(out\)
mkdir -p /nix/store/viiqpcb1p86ga71f6w91i8pddjnsklji-firmware-linux-nonfree-2018-03-20/lib/firmware
cp -r * /nix/store/viiqpcb1p86ga71f6w91i8pddjnsklji-firmware-linux-nonfree-2018-03-20/lib/firmware
rm -rf /nix/store/viiqpcb1p86ga71f6w91i8pddjnsklji-firmware-linux-nonfree-2018-03-20/lib/firmware/usbdux
find /nix/store/viiqpcb1p86ga71f6w91i8pddjnsklji-firmware-linux-nonfree-2018-03-20/lib/firmware \( -name 'WHENCE' -or -name 'LICENSE.*' -or \
	-name 'LICENCE.*' \) -exec rm -- {} \;
/nix/store/viiqpcb1p86ga71f6w91i8pddjnsklji-firmware-linux-nonfree-2018-03-20
```
