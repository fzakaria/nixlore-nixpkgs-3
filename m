From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add missing file dependency
Date: Wed, 09 May 2018 08:34:17 +0000
Message-ID: <40192.c387664864@nixpkgs.nixlore.dev>
In-Reply-To: <40192@nixpkgs.nixlore.dev>
References: <40192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40192#issuecomment-387664864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40192&attempt_id=d2ac4917-9203-40c7-ac9d-7670d9ba0789)

Attempted: singularity

Partial log (click to expand)
```
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-localimage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-debootstrap.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-busybox.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/deffile-driver-arch.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/checks.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/libexec/singularity/bootstrap-scripts/functions: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/bin/run-singularity: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1/bin/singularity: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/6mx9izpbix50iwhj46vynj6zql5n9kjn-singularity-2.5.1
```
