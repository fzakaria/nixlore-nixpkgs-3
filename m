From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Fri, 12 Aug 2016 13:17:46 +0000
Message-ID: <12895.c239443474@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239443474
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More errors trying to start X server on physical machine:

```
[     4.945] (EE) Failed to load /nix/store/09rxw0zjz1addh07xm1prciv9bh34gqs-xf86-video-cirrus-1.5.3/lib/xorg/modules/drivers/cirrus_drv.so: /nix/store/09rxw0zjz1addh07xm1prciv9bh34gqs-xf86-video-cirrus-1.5.3/lib/xorg/modules/drivers/cirrus_drv.so: undefined symbol: LgAvailableOptions
[     4.945] (EE) Failed to load /nix/store/0fzz9hdcm1gmiignk652kz1cw1ciic1j-xf86-video-intel-2016-05-22/lib/xorg/modules/drivers/intel_drv.so: /nix/store/0fzz9hdcm1gmiignk652kz1cw1ciic1j-xf86-video-intel-2016-05-22/lib/xorg/modules/drivers/intel_drv.so: undefined symbol: vgaHWFreeHWRec
[     4.945] (EE) Failed to load /nix/store/6z2svpyxglwd9jhw6lgnchjclbblcaz3-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers/vesa_drv.so: /nix/store/6z2svpyxglwd9jhw6lgnchjclbblcaz3-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers/vesa_drv.so: undefined symbol: VBESetModeParameters
[     5.012] (EE) Failed to load /nix/store/4qz4kwrm8s5a2hry78pp8cfmwg9cv8qm-xf86-video-vmware-13.1.0/lib/xorg/modules/drivers/vmware_drv.so: /nix/store/4qz4kwrm8s5a2hry78pp8cfmwg9cv8qm-xf86-video-vmware-13.1.0/lib/xorg/modules/drivers/vmware_drv.so: undefined symbol: ShadowFBInit2
```
