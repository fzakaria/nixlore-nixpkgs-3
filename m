From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Tue, 30 Oct 2018 15:14:53 +0000
Message-ID: <49185.c434341702@nixpkgs.nixlore.dev>
In-Reply-To: <49185@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#issuecomment-434341702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49185&attempt_id=46a0f90d-da58-43b6-aaed-bd578fbd0d80)

Attempted: virtualgl

The following builds were skipped because they don't evaluate on x86_64-linux: bumblebee

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/lib  /nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin
patching script interpreter paths in /nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2
/nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin/vglserver_config: interpreter directive changed from "/bin/sh" to "/nix/store/9141n7v9la8kk8flzsnkzsvqlsd8wxia-bash-4.4-p23/bin/sh"
/nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin/vglgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/9141n7v9la8kk8flzsnkzsvqlsd8wxia-bash-4.4-p23/bin/sh"
/nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin/vglrun: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9141n7v9la8kk8flzsnkzsvqlsd8wxia-bash-4.4-p23/bin/bash"
/nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin/vgllogin: interpreter directive changed from "/bin/sh" to "/nix/store/9141n7v9la8kk8flzsnkzsvqlsd8wxia-bash-4.4-p23/bin/sh"
/nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2/bin/vglconnect: interpreter directive changed from "/bin/sh" to "/nix/store/9141n7v9la8kk8flzsnkzsvqlsd8wxia-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i4qxmp8zagklbrwa3g9c5qc9vxr1j092-virtualgl-lib-2.5.2...
building '/nix/store/2m3d17mimkrfvdmjyamvbbz5wh64c3lk-virtualgl-2.5.2.drv'...
/nix/store/n37jmykx5dfds9sjaynqx7n3c5b98lq3-virtualgl-2.5.2
```
