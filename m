From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.2_=E2=86=92_0.12.3_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Mon, 16 Jul 2018 08:49:09 +0000
Message-ID: <43569.c405183070@nixpkgs.nixlore.dev>
In-Reply-To: <43569@nixpkgs.nixlore.dev>
References: <43569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43569#issuecomment-405183070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43569&attempt_id=679351dd-9b94-4ade-906d-839998984174)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/bin/geary
Wrapping program /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3
shrinking /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/bin/.geary-wrapped
shrinking /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/lib/geary/web-extensions/libgeary-web-process.so
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/lib  /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/bin 
patching script interpreter paths in /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3
/nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-geary-0.12.3.drv-0 in /nix/store/qd0hk88fzgnb4jhw1ki1acmwllmsr0bi-geary-0.12.3...
```
