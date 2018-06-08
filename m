From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.0 -> 3.0.1
Date: Fri, 08 Jun 2018 11:08:52 +0000
Message-ID: <41672.c395728916@nixpkgs.nixlore.dev>
In-Reply-To: <41672@nixpkgs.nixlore.dev>
References: <41672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41672#issuecomment-395728916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41672&attempt_id=cd11644a-ef09-4013-a1ac-0fc84e58719e)

Attempted: lxc

Partial log (click to expand)
```
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/hooks/ubuntu-cloud-prep: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/hooks/mountecryptfsroot: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/hooks/clonehostname: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/templates/lxc-oci: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/templates/lxc-local: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/templates/lxc-download: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/share/lxc/templates/lxc-busybox: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1...
moving /nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/sbin/* to /nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1/bin
/nix/store/zlm48lj8cxygisvmifm6yfnx83yv6hza-lxc-3.0.1
```
