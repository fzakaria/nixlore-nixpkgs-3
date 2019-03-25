From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building error with fish and bumblebee
Date: Mon, 25 Mar 2019 05:27:00 +0000
Message-ID: <58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58240
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
copying path '/nix/store/j760dlcln1vdqxcgbh38sgxl1lm3kswv-source' from 'https://cache.nixos.org'...
building '/nix/store/y2qc432vmn9spfgd24d3p9jg9xa9hinq-hugin-2018.0.0.drv'...
building '/nix/store/fh0bxmkj7vsbb5wmmiyv3s15ywajvdvp-options-db.xml.drv'...
building '/nix/store/p89bkk0p8hgwg6xfrw4x3pbf2nmw3la2-primus-lib-2015-04-28.drv'...
while setting up the build environment: executing '/nix/store/vqq275dnd5lbjfdxffa8864w4mxrinx2-bash-4.4-p23/bin/bash': Exec format error
building '/nix/store/gcg4iiga6812j4cw0vbgvi6nqqc4y35k-pycharm-professional-2018.3.4.drv'...
building '/nix/store/z6a03l628m4gpfbcxp5w06df2p31d9n6-reload-container.drv'...
building '/nix/store/ix2hcsdlcjqrab17m49897vlfgds4dd7-ssh-askpass-wrapper.drv'...
builder for '/nix/store/p89bkk0p8hgwg6xfrw4x3pbf2nmw3la2-primus-lib-2015-04-28.drv' failed with exit code 1
cannot build derivation '/nix/store/091r4kz6gaph6y2wj00jsfaxcmha0hhr-primusrun.drv': 1 dependencies couldn't be built
building '/nix/store/ikqhdcj98fyz24xbx76dpp9inckhr3ig-strace-5.0_fish-completions.drv'...
building '/nix/store/1ijvfhp470dnf3y793a3kdg19yd87ggk-sudo-1.8.27_fish-completions.drv'...
cannot build derivation '/nix/store/qidbrmjr5090qmnbhy260f12cv586d91-primusrun_fish-completions.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58240
