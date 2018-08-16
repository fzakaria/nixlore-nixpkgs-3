From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.5.2 -> 2.6.0
Date: Thu, 16 Aug 2018 20:26:35 +0000
Message-ID: <45142.c413673839@nixpkgs.nixlore.dev>
In-Reply-To: <45142@nixpkgs.nixlore.dev>
References: <45142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45142#issuecomment-413673839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45142&attempt_id=44a46b23-bec9-4ecd-83b4-4ab7cb3d573e)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
/nix/store/4kcjw0lfbij7q29m5nqh6dp962n9i8wi-singularity-2.6.0
```
