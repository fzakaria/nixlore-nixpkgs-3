From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Wed, 28 Mar 2018 00:38:36 +0000
Message-ID: <37930.c376720852@nixpkgs.nixlore.dev>
In-Reply-To: <37930@nixpkgs.nixlore.dev>
References: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930#issuecomment-376720852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37930&attempt_id=31be8ba2-6a02-4d58-b4de-23b118367934)

Attempted: firmwareLinuxNonfree

Partial log (click to expand)
```
build flags: SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash
make: Nothing to be done for 'all'.
installing
install flags: install SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash DESTDIR=\$\(out\)
mkdir -p /nix/store/8i1r92pmjz9gg8wn8ik1fb092sml5qml-firmware-linux-nonfree-2018-03-20/lib/firmware
cp -r * /nix/store/8i1r92pmjz9gg8wn8ik1fb092sml5qml-firmware-linux-nonfree-2018-03-20/lib/firmware
rm -rf /nix/store/8i1r92pmjz9gg8wn8ik1fb092sml5qml-firmware-linux-nonfree-2018-03-20/lib/firmware/usbdux
find /nix/store/8i1r92pmjz9gg8wn8ik1fb092sml5qml-firmware-linux-nonfree-2018-03-20/lib/firmware \( -name 'WHENCE' -or -name 'LICENSE.*' -or \
        -name 'LICENCE.*' \) -exec rm -- {} \;
/nix/store/8i1r92pmjz9gg8wn8ik1fb092sml5qml-firmware-linux-nonfree-2018-03-20
```
