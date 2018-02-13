From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Tue, 13 Feb 2018 04:11:56 +0000
Message-ID: <34872.c365145530@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-365145530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=62968763-a5c5-4175-b140-df6e96f5d3ad)

Partial log (click to expand)
```
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib64/libgcc_s.so' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib64/libgcc_s.so'
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib64/libgcc_s.so.1'
collision between `/nix/store/zhx0mndbdj0191b8ia2vyp85y36pwdkq-shadow-4.5/etc/login.defs' and `/nix/store/h7n3f3mbq5qdzcpvn7slidhi7xrqmhrp-conda-shell-chrootenv-etc/etc/login.defs'
collision between `/nix/store/zhx0mndbdj0191b8ia2vyp85y36pwdkq-shadow-4.5/etc/pam.d' and `/nix/store/h7n3f3mbq5qdzcpvn7slidhi7xrqmhrp-conda-shell-chrootenv-etc/etc/pam.d'
created 1149 symlinks in user environment
building '/nix/store/qzifyl0rmik5hh9qzjs4wihqgdh461j7-conda-shell-fhs.drv'...
building '/nix/store/w33ybqgd797fb684dsw7ixdjzcc71a3q-conda-shell-init.drv'...
building '/nix/store/skn6bz6hxsxvfa07ikb28zqsp3cirxvv-conda-shell.drv'...
/nix/store/lhb4l1ghz0qjn0x3sx29lal6jcz4ip17-conda-shell
```
