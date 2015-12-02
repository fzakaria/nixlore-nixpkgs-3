From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: cycle in store involving fontconfig
Date: Wed, 02 Dec 2015 14:54:09 +0000
Message-ID: <11405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11405
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Branch: `closure-size`
Commit-id: `e289717414ae4e730586563122591a68820f7c25`

```
cycle detected in the references of ‘/nix/store/7hsa6fdfmiabq97v4hxni6rbjrq29vw4-freetype-2.5.4’
building path(s) ‘/nix/store/8v80k82yd8jmqa62nhhhcnyvrh75908p-fontconfig-2.10.2-bin’, ‘/nix/store/a2f4zka6i22rx99k50rilw8aryd1pxrw-fontconfig-2.10.2’, ‘/nix/store/hphykavp71hivb8fp1d0fxn2biy43qdr-fontconfig-2.10.2-lib’, ‘/nix/store/zbjd8sly8mk40mgc0kyb2gkhd1f3nx18-fontconfig-2.10.2-dev’
cannot build derivation ‘/nix/store/dymqxga6v2knp9xhm5j63212zyy09apr-python2.7-reportlab-3.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2fzfiw91z31g4qvfj3ylhndg69xjfp86-hplip-3.15.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mqasw81nchxqi6spiazajf5l0qhghlkr-cups-progs.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v0p3vhm03jaqqkh60gxcykaqg87j0vq3-etc-file.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xmicw1fj77ycwznb6j71khk2i419kffg-etc-file.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/853q90n4dmipwc1b8j2ldbypawp82qgb-etc.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11405
