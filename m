From: "vicgc" <vicgc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Tue, 04 Dec 2018 19:59:29 +0000
Message-ID: <51097.c444236962@nixpkgs.nixlore.dev>
In-Reply-To: <51097@nixpkgs.nixlore.dev>
References: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-444236962
X-GitHub-Login: vicgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same here, hardened kernel 4.18.17 and build failed.


building '/nix/store/6h9asn7rc93dbwfcs6xaj3k0qgxmg0vh-libtxc_dxtn-1.0.1.drv'...
while setting up the build environment: executing '/nix/store/xgf4vra77qrww0n228hd80jsdccdp54w-bash-4.4-p23/bin/bash': Exec format error
builder for '/nix/store/6h9asn7rc93dbwfcs6xaj3k0qgxmg0vh-libtxc_dxtn-1.0.1.drv' failed with exit code 1
building '/nix/store/cfwj5yjby2xvagyj69zd1yx8hdhi27ay-lightdm.pam.drv'...
cannot build derivation '/nix/store/maynq4fxxjc217figygdrgg5q9xnw6yy-mesa-drivers+txc-18.1.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wv9b4ayvgnpkvwz81zkk0lm9w4v5pd1y-opengl-drivers-32bit.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q61vc27rdbcsrhxifiw89w1qdjax1amh-nixos-system-brix-18.09.1534.d45a0d7a4f5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q61vc27rdbcsrhxifiw89w1qdjax1amh-nixos-system-brix-18.09.1534.d45a0d7a4f5.drv' failed

Thanks
