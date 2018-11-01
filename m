From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.3 -> 3.6.1
Date: Thu, 01 Nov 2018 09:34:20 +0000
Message-ID: <49460.c434984921@nixpkgs.nixlore.dev>
In-Reply-To: <49460@nixpkgs.nixlore.dev>
References: <49460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49460#issuecomment-434984921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49460&attempt_id=cafe9966-c9e4-418a-8542-6b13db287bd4)

Attempted: platformio

Partial log (click to expand)
```
collision between `/nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib/libgcc_s.so.1' and `/nix/store/7sdj151dlg1khkkqrycvs5jfp9i59ydp-glibc-multi-2.27/lib/libgcc_s.so.1'
collision between `/nix/store/vslcivmlk95wbib95zpizycg712rcfxl-shadow-4.6/etc/login.defs' and `/nix/store/3cbbzmfqlgry4q6pb0hbahkqhv1jc12r-platformio-chrootenv-etc/etc/login.defs'
collision between `/nix/store/vslcivmlk95wbib95zpizycg712rcfxl-shadow-4.6/etc/pam.d' and `/nix/store/3cbbzmfqlgry4q6pb0hbahkqhv1jc12r-platformio-chrootenv-etc/etc/pam.d'
created 1763 symlinks in user environment
building '/nix/store/m1ppcrcm7iciih03ar8ymha36xqjrzqw-platformio-usr-multi.drv'...
created 936 symlinks in user environment
building '/nix/store/rd9yx6g26qyzp6b6m8h9cizs8fzdmgss-platformio-fhs.drv'...
building '/nix/store/pbq1rxns6jmjsm14f8kjx1j5mvybf3z6-platformio-init.drv'...
building '/nix/store/m90y2z0861rr6i9h0sngn1fdbxi61hjj-platformio.drv'...
/nix/store/9npan03nlab77nvbxjrr2qk2nmrxp0vc-platformio
```
