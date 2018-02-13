From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Tue, 13 Feb 2018 04:11:41 +0000
Message-ID: <34872.c365145496@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-365145496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=d19732ef-8aff-44c4-9786-45210633e1a3)

Partial log (click to expand)
```
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib64/libgcc_s.so.1'
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib/libgcc_s.so' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib/libgcc_s.so'
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/w2kj9zddzmfsjmkfnbnypblm54hdi9d7-shadow-4.5/etc/login.defs' and `/nix/store/9i4m29p8nslxjq7rqbbvb1j0y7s840zr-conda-shell-chrootenv-etc/etc/login.defs'
collision between `/nix/store/w2kj9zddzmfsjmkfnbnypblm54hdi9d7-shadow-4.5/etc/pam.d' and `/nix/store/9i4m29p8nslxjq7rqbbvb1j0y7s840zr-conda-shell-chrootenv-etc/etc/pam.d'
created 1163 symlinks in user environment
building path(s) ‘/nix/store/0qhpl5d4009xfgncjs3a5fyhlb3zc8rx-conda-shell-fhs’
building path(s) ‘/nix/store/r25zy2hzw2za42idjbzwvp1yxmkc87bg-conda-shell-init’
building path(s) ‘/nix/store/qpzbjv2yclh49gfmfsnd1qmnqf6k3ysf-conda-shell’
/nix/store/qpzbjv2yclh49gfmfsnd1qmnqf6k3ysf-conda-shell
```
