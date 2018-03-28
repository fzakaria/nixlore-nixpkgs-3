From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Wed, 28 Mar 2018 04:01:23 +0000
Message-ID: <37852.c376754028@nixpkgs.nixlore.dev>
In-Reply-To: <37852@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#issuecomment-376754028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37852&attempt_id=adcc66ef-f796-4ba8-af7e-1e6a462c76d6)

Attempted: terraform-provider-libvirt

Partial log (click to expand)
```
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-terraform-provider-libvirt-0.3.drv-0 in /nix/store/ggahpiyzhql36rqrxcb9rx1fvbbxm7d5-terraform-provider-libvirt-0.3...
cannot find section .dynamic
/nix/store/7c511gzvpdgyz8nz4m9gk96zrkcyfips-terraform-provider-libvirt-0.3-bin
```
