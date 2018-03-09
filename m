From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Fri, 09 Mar 2018 20:33:22 +0000
Message-ID: <36691.c371937520@nixpkgs.nixlore.dev>
In-Reply-To: <36691@nixpkgs.nixlore.dev>
References: <36691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36691#issuecomment-371937520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36691&attempt_id=29dd6b64-eebf-4234-94de-dfc09b0a3915)

Partial log (click to expand)
```
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s1qadgbscd3hn9ywnz6c15rc50m35ksr-singularity-2.4.2
```
