From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-libvirt: init at 0.3
Date: Mon, 26 Mar 2018 15:55:05 +0000
Message-ID: <37852.c376216627@nixpkgs.nixlore.dev>
In-Reply-To: <37852@nixpkgs.nixlore.dev>
References: <37852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37852#issuecomment-376216627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37852&attempt_id=2293575d-5d1d-4df8-878a-526e3779a168)

Attempted: terraform-provider-libvirt

Partial log (click to expand)
```
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3/share/go/src/github.com/dmacvicar/terraform-provider-libvirt/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qkypxsl7f1n835cd8fmavk5yx8mwg87k-terraform-provider-libvirt-0.3...
cannot find section .dynamic
/nix/store/hs7mny70hgg2vh244dx6z8a1d3zig53b-terraform-provider-libvirt-0.3-bin
```
