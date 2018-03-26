From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Mon, 26 Mar 2018 15:53:34 +0000
Message-ID: <37852.c376216069@nixpkgs.nixlore.dev>
In-Reply-To: <37852@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#issuecomment-376216069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37852&attempt_id=8f226a84-1d7f-4910-8fc9-c8335221e8bb)

Attempted: terraform-provider-libvirt

Partial log (click to expand)
```
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/terraform-providers/terraform-provider-ignition/scripts/changelog-links.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/terraform-providers/terraform-provider-ignition/scripts/errcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/terraform-providers/terraform-provider-ignition/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/terraform-providers/terraform-provider-ignition/scripts/gogetcookie.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/ulikunitz/xz/doc/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/6mpi3jjl0gzk6ixansq0v2340fwlzx5b-terraform-provider-libvirt-0.3...
cannot find section .dynamic
/nix/store/2jcgbrprrlpi29i72byjbh8xk7kkq9q4-terraform-provider-libvirt-0.3-bin
```
