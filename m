From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 05:14:00 +0000
Message-ID: <34872.c364830707@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-364830707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=9d8924fb-7ab1-489d-a80a-be230f64607c)

Partial log (click to expand)
```
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib64/libgcc_s.so' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib64/libgcc_s.so'
collision between `/nix/store/kzgnkvjy768hd8k3q0p61zchhv17kg3p-gcc-6.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/fij62nvzlwdgih6hgdahv9mxrlzy7kna-glibc-2.26-131/lib64/libgcc_s.so.1'
collision between `/nix/store/zhx0mndbdj0191b8ia2vyp85y36pwdkq-shadow-4.5/etc/login.defs' and `/nix/store/h7n3f3mbq5qdzcpvn7slidhi7xrqmhrp-conda-shell-chrootenv-etc/etc/login.defs'
collision between `/nix/store/zhx0mndbdj0191b8ia2vyp85y36pwdkq-shadow-4.5/etc/pam.d' and `/nix/store/h7n3f3mbq5qdzcpvn7slidhi7xrqmhrp-conda-shell-chrootenv-etc/etc/pam.d'
created 1148 symlinks in user environment
building '/nix/store/94lrd8k4qvncb462idygximfp5n011zv-conda-shell-fhs.drv'...
building '/nix/store/k0rai71m4kq53b5kg77wz6cf264d40mc-conda-shell-init.drv'...
building '/nix/store/slcx530hyiaig829r3hph7sskyj407kh-conda-shell.drv'...
/nix/store/5h6kg5x1644si26rq4l2ybyv8xma140q-conda-shell
```
