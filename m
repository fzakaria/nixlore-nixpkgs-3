From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.5 -> 2.4.6
Date: Fri, 20 Apr 2018 07:42:35 +0000
Message-ID: <39196.c383011416@nixpkgs.nixlore.dev>
In-Reply-To: <39196@nixpkgs.nixlore.dev>
References: <39196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39196#issuecomment-383011416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39196&attempt_id=06d1bc33-41d4-40c4-98ae-7f421b14eb5f)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/9phcyx36pkgng8srxpmksmc1lsk5yc7m-singularity-2.4.6
```
