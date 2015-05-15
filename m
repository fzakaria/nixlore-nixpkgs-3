From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update SHA256 for hplip plugin
Date: Fri, 15 May 2015 12:07:19 +0000
Message-ID: <7850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7850
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hplip plugin SHA256 appears incorrect for version `hplip-3.15.2`.

```
output path ‘/nix/store/671z0sx0giw5jbj14gmfh1q59zq9rc9n-hplip-3.15.2-plugin.run’ should have sha256 hash ‘0j8z8m3ygwahka7jv3hpzvfz187lh3kzzjhcy7grgaw2k01v5frm’, instead has ‘1pzxv9yway1x1m5grz6042p54ldh7jcgv4qrkjhlcb4vr9plwql9’
cannot build derivation ‘/nix/store/d3d745f7inx788wfhjmx0k4868lj2wln-hplip-3.15.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/k85x3ddk13mnhrarm8k7fd1vrw8lyqdg-cups-progs.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7lfx6595pgx8yypnmsmg8wmh1zg2p8zz-etc-file.drv’: 1 dependencies couldn't be built                                                                          
cannot build derivation ‘/nix/store/sr9qgjf5qwc1mkj1jchnyrhx417bvfxy-etc-file.drv’: 1 dependencies couldn't be built                                                                          
cannot build derivation ‘/nix/store/shcbcyxgaxypiy9i1nzr9s20n8npng1n-unit-cups.service.drv’: 2 dependencies couldn't be built                                                                 
cannot build derivation ‘/nix/store/4c7qn2349plmwvy83j1mdqjdny6df57x-system-units.drv’: 1 dependencies couldn't be built                                                                      
cannot build derivation ‘/nix/store/560429ph8slvm5nm53z4xyx1wn0g3l22-etc.drv’: 3 dependencies couldn't be built                                                                               
cannot build derivation ‘/nix/store/6mm8171bgqfxpsj29v9gy1kfcg82fay7-nixos-15.05pre61966.75ebc3c.drv’: 1 dependencies couldn't be built                                                       
error: build of ‘/nix/store/6mm8171bgqfxpsj29v9gy1kfcg82fay7-nixos-15.05pre61966.75ebc3c.drv’ failed                                                                                          
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7850
base-commit: 949746f9f549e8cad253d1f99867068f4a8ce0e6
