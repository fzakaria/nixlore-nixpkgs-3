From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-machine-kvm: 0.8.2 -> 0.10.0, docker-machine-kvm2: use minikube source
Date: Sat, 20 Oct 2018 20:02:58 +0000
Message-ID: <48758.c431613769@nixpkgs.nixlore.dev>
In-Reply-To: <48758@nixpkgs.nixlore.dev>
References: <48758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48758#issuecomment-431613769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48758&attempt_id=129cac65-ede2-4ba7-996e-59b11c0764e2)

Attempted: docker-machine-kvm, docker-machine-kvm2

Partial log (click to expand)
```
k8s.io/minikube/cmd/drivers/kvm
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ryffv6yljxdmyg06aznx2c1kdfb689i-docker-machine-kvm2-0.30.0-bin
shrinking /nix/store/4ryffv6yljxdmyg06aznx2c1kdfb689i-docker-machine-kvm2-0.30.0-bin/bin/docker-machine-driver-kvm2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ryffv6yljxdmyg06aznx2c1kdfb689i-docker-machine-kvm2-0.30.0-bin/bin
patching script interpreter paths in /nix/store/4ryffv6yljxdmyg06aznx2c1kdfb689i-docker-machine-kvm2-0.30.0-bin
checking for references to /build in /nix/store/4ryffv6yljxdmyg06aznx2c1kdfb689i-docker-machine-kvm2-0.30.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
