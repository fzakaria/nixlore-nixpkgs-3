From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Mon, 05 Mar 2018 07:28:55 +0000
Message-ID: <35513.c370331949@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-370331949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=9e0c8e17-c39d-4149-9f65-2a51c66410ff)

Partial log (click to expand)
```
cannot build derivation '/nix/store/gm7cclmjrziflapvyvhgjdi7vx1afjzy-epiphany-3.26.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8ms125v0aaf1b2n94c9vavi8azpb9gjv-gnome-online-accounts-3.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z2ql2bdfj1zfcj44cxfwrk7yndw35fp6-gnome-control-center-3.26.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/bw3ylj5z4yin2z1f0ghwq68jidpqvvf2-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4inqnp9ghxmb125m26ixhhk2wcv6jyz4-evolution-data-server-3.26.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hvignjhwbklwkg5hy1k2fmg319h7zflr-gnome-shell-3.26.2.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/bp10wfdipxyrlkcw5k4sd1rmllqxfgxj-tracker-miners-2.0.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/igsqhkkw62xdzwby5sird52bdcfyj4iw-nautilus-3.26.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jhrb3i14il0d7m595jh8widcmvazw4m9-deja-dup-36.3.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gm7cclmjrziflapvyvhgjdi7vx1afjzy-epiphany-3.26.4.drv', '/nix/store/hvignjhwbklwkg5hy1k2fmg319h7zflr-gnome-shell-3.26.2.drv', '/nix/store/jhrb3i14il0d7m595jh8widcmvazw4m9-deja-dup-36.3.drv' failed
```
