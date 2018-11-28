From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add checkPhase
Date: Wed, 28 Nov 2018 10:14:51 +0000
Message-ID: <42374.c442393644@nixpkgs.nixlore.dev>
In-Reply-To: <42374@nixpkgs.nixlore.dev>
References: <42374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42374#issuecomment-442393644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42374&attempt_id=42bd519d-e0a3-4521-9ad9-d1d3e8cc97fe)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/gjqxp8h1r33mkb83hfwx0yw6ls0h5043-singularity-2.6.0
```
