From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Wed, 14 Mar 2018 09:17:20 +0000
Message-ID: <36845.c372953641@nixpkgs.nixlore.dev>
In-Reply-To: <36845@nixpkgs.nixlore.dev>
References: <36845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36845#issuecomment-372953641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36845&attempt_id=ed98b86d-f7f0-446b-a953-032f2faf6cf7)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/l4krx3m1rmlxzcggrahkqmm6dfqk2znc-singularity-2.4.2
```
