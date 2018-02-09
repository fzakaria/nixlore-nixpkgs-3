From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 10:14:50 +0000
Message-ID: <34758.c364392762@nixpkgs.nixlore.dev>
In-Reply-To: <34758@nixpkgs.nixlore.dev>
References: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758#issuecomment-364392762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34758&attempt_id=a216ae85-0e00-4138-8305-9b05ba7ad8c4)

Partial log (click to expand)
```
  DEPMOD  4.14.18
make: Leaving directory '/nix/store/2qmgq2ivhk5mysv88sd3nh442mfwszdx-linux-4.14.18-dev/lib/modules/4.14.18/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgwm2k2bl3i0fbgh0xph4a1an7dgzhl2-virtualbox-modules-5.1.32-4.14.18
stripping (with flags -S) in /nix/store/rgwm2k2bl3i0fbgh0xph4a1an7dgzhl2-virtualbox-modules-5.1.32-4.14.18/lib 
patching script interpreter paths in /nix/store/rgwm2k2bl3i0fbgh0xph4a1an7dgzhl2-virtualbox-modules-5.1.32-4.14.18
checking for references to /tmp/nix-build-virtualbox-modules-5.1.32-4.14.18.drv-0 in /nix/store/rgwm2k2bl3i0fbgh0xph4a1an7dgzhl2-virtualbox-modules-5.1.32-4.14.18...
/nix/store/6fj3mf5hprl3iy0k20k2wbg2nw1d3rc4-virtualbox-modules-5.1.32-4.15
/nix/store/rgwm2k2bl3i0fbgh0xph4a1an7dgzhl2-virtualbox-modules-5.1.32-4.14.18
/nix/store/hmbiyp5bbfwiif2a7js234cn18am39x9-virtualbox-modules-5.1.32-4.9.80
```
