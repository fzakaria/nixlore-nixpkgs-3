From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4.6 -> 2.5.1
Date: Tue, 08 May 2018 20:51:24 +0000
Message-ID: <40172.c387538391@nixpkgs.nixlore.dev>
In-Reply-To: <40172@nixpkgs.nixlore.dev>
References: <40172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40172#issuecomment-387538391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40172&attempt_id=4c7685ed-dd2d-45e2-a738-5d9a8595e22f)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/p86wvvv02m6cr84lbf9dz05y34wm5rpp-singularity-2.5.1
```
