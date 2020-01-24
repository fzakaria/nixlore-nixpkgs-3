From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatoolkit 10.2 is broken
Date: Fri, 24 Jan 2020 19:22:51 +0000
Message-ID: <78431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78431
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I believe the build failure emerged post https://github.com/NixOS/nixpkgs/commit/7a01e9096e94c924374eff58ace157ba2bcbc55d. 

I think the build failure is caused by
```rmdir: failed to remove '/nix/store/vqsy7ga805f95kz7hbkmmdsv2201mi7f-cudatoolkit-10.2.89/share': Directory not empty```

https://hydra.nix-data.org/build/134/nixlog/65/tail

Maintainer information:
cc @nand0p

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78431
