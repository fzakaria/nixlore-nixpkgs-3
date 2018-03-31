From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.2 -> 2.4.5
Date: Sat, 31 Mar 2018 03:15:43 +0000
Message-ID: <38163.c377661796@nixpkgs.nixlore.dev>
In-Reply-To: <38163@nixpkgs.nixlore.dev>
References: <38163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38163#issuecomment-377661796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38163&attempt_id=3ab4b7b5-2427-48e0-9720-12b0b76fdb66)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/japkzzvp8icw8jwkqvyk4pd58yslkk8q-singularity-2.4.5
```
