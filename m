From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installer graphical cd no more reproducible
Date: Thu, 23 Oct 2014 14:22:17 +0000
Message-ID: <4636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4636
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At nixpkgs unstable commit 773e804 cc @iElectric 

```
$ nix-build nixos/release.nix -A iso_graphical.x86_64-linux 2>&1|grep nixos
  /nix/store/3yhdisk4gaj8dk9m347b7qy0h8jrr0pd-nixos-14.11pre56789.gfedcba.drv
  /nix/store/cnira6vsphdcpsf5ssf5na5lmy0c9nq5-nixos-14.11pre56789.gfedcba.drv
  /nix/store/qj84lqa0m7c8p8g31i2gpfm4y0c1m1i0-nixos-iso-14.11pre56789.gfedcba.drv
building path(s) `/nix/store/2zi3nwv8jgx730h8sm0lvfiinwzq8mxy-nixos-14.11pre56789.gfedcba'
[pbuilding /nix/store/2zi3nwv8jgx730h8sm0lvfiinwzq8mxy-nixos-14.11pre56789.gfedcba
^C
$ nix-build nixos/release.nix -A iso_graphical.x86_64-linux 2>&1|grep nixos
  /nix/store/0k0vmlci7a4i3ig59m02gdw6x59d120j-nixos-14.11pre56789.gfedcba.drv
  /nix/store/5b8xnl64bg53gx86728001qg7cf7nja6-nixos-iso-14.11pre56789.gfedcba.drv
  /nix/store/kx1rg7fv289nfrvap50pbsc3al0yg83i-nixos-14.11pre56789.gfedcba.drv
building path(s) `/nix/store/20yqqp0pbh4k21xjhc4md64bnk346v5n-nixos-14.11pre56789.gfedcba'
[pbuilding /nix/store/20yqqp0pbh4k21xjhc4md64bnk346v5n-nixos-14.11pre56789.gfedcba
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4636
