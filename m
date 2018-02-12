From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 05:14:09 +0000
Message-ID: <34872.c364830731@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-364830731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=a07928e4-653c-4370-952f-23fa2a79be58)

Partial log (click to expand)
```
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib64/libgcc_s.so' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib64/libgcc_s.so'
collision between `/nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/diqn7sliwgm97bv83aklxxmpjdz4n2sj-glibc-multi-2.26-131/lib64/libgcc_s.so.1'
collision between `/nix/store/w2kj9zddzmfsjmkfnbnypblm54hdi9d7-shadow-4.5/etc/login.defs' and `/nix/store/9i4m29p8nslxjq7rqbbvb1j0y7s840zr-conda-shell-chrootenv-etc/etc/login.defs'
collision between `/nix/store/w2kj9zddzmfsjmkfnbnypblm54hdi9d7-shadow-4.5/etc/pam.d' and `/nix/store/9i4m29p8nslxjq7rqbbvb1j0y7s840zr-conda-shell-chrootenv-etc/etc/pam.d'
created 1162 symlinks in user environment
building '/nix/store/5alv2fg6cbii6axl5dm7vmzc04w5wvjf-conda-shell-fhs.drv'...
building '/nix/store/7sjx0l2j0hq21ygirw58qdb4w22ahg8a-conda-shell-init.drv'...
building '/nix/store/hpgi0m4lr71gq2xs0v7akah2w8v0swf2-conda-shell.drv'...
/nix/store/g8qikismr6h66hn094c1ciirdcbvjgw6-conda-shell
```
