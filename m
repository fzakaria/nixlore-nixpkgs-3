From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Sun, 18 Feb 2018 18:27:19 +0000
Message-ID: <34872.c366536153@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-366536153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=0a646c52-c2b9-4705-a84b-3e68e03f3a2f)

Partial log (click to expand)
```
collision between `/nix/store/q3d0qg3rsdjkfw7zbxa5cd71rfsbspl0-gcc-6.4.0-lib/lib64/libgcc_s.so' and `/nix/store/6aqa4qjkx4q1zxinkrp14r2k1k13ph8p-glibc-2.26-131/lib64/libgcc_s.so'
collision between `/nix/store/q3d0qg3rsdjkfw7zbxa5cd71rfsbspl0-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/6aqa4qjkx4q1zxinkrp14r2k1k13ph8p-glibc-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/q3d0qg3rsdjkfw7zbxa5cd71rfsbspl0-gcc-6.4.0-lib/lib/libgcc_s.so' and `/nix/store/6aqa4qjkx4q1zxinkrp14r2k1k13ph8p-glibc-2.26-131/lib/libgcc_s.so'
collision between `/nix/store/hl22lhhz9bfin4bp3pjq6i1xmw8acr6y-shadow-4.5/etc/pam.d' and `/nix/store/l463zacwgdwc4nc2ylvdqfklwys23pcc-conda-shell-chrootenv-etc/etc/pam.d'
collision between `/nix/store/hl22lhhz9bfin4bp3pjq6i1xmw8acr6y-shadow-4.5/etc/login.defs' and `/nix/store/l463zacwgdwc4nc2ylvdqfklwys23pcc-conda-shell-chrootenv-etc/etc/login.defs'
created 1149 symlinks in user environment
building '/nix/store/09jsyfrxvr1ilhr0bx3p8mqv6i9cami8-conda-shell-fhs.drv'...
building '/nix/store/51a8gdcpi9b4w0x347dlryk5b0n2f8kr-conda-shell-init.drv'...
building '/nix/store/basr4zvk7yqmr1kagsbm90k9pqb9gyvh-conda-shell.drv'...
/nix/store/a9y08alhd6ji31rqjyr8a2p5f3nl1si2-conda-shell
```
