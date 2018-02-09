From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 10:15:30 +0000
Message-ID: <34758.c364392910@nixpkgs.nixlore.dev>
In-Reply-To: <34758@nixpkgs.nixlore.dev>
References: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758#issuecomment-364392910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34758&attempt_id=4a961c73-4950-45cb-8a5b-97bd206d56b5)

Partial log (click to expand)
```
  CC [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.1.32-4.9.80.drv-0/install/src/vboxguest-5.1.32/vboxvideo/vbox_prime.o
  LD [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.1.32-4.9.80.drv-0/install/src/vboxguest-5.1.32/vboxvideo/vboxvideo.o
  Building modules, stage 2.
  MODPOST 1 modules
  CC      /tmp/nix-build-VirtualBox-GuestAdditions-5.1.32-4.9.80.drv-0/install/src/vboxguest-5.1.32/vboxvideo/vboxvideo.mod.o
  LD [M]  /tmp/nix-build-VirtualBox-GuestAdditions-5.1.32-4.9.80.drv-0/install/src/vboxguest-5.1.32/vboxvideo/vboxvideo.ko
make[2]: Leaving directory '/nix/store/934h2fdaf99l6qjqxqhzm00is9z01avs-linux-4.9.80-dev/lib/modules/4.9.80/build'
make[1]: Leaving directory '/tmp/nix-build-VirtualBox-GuestAdditions-5.1.32-4.9.80.drv-0/install/src/vboxguest-5.1.32/vboxvideo'
/nix/store/hmbiyp5bbfwiif2a7js234cn18am39x9-virtualbox-modules-5.1.32-4.9.80
/nix/store/wlahglrms2p2k4xj474vp7vcc1cr3yfd-VirtualBox-GuestAdditions-5.1.32-4.9.80
```
