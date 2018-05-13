From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: add missing virt-install runtime dependencies
Date: Sun, 13 May 2018 17:56:45 +0000
Message-ID: <40380.c388644485@nixpkgs.nixlore.dev>
In-Reply-To: <40380@nixpkgs.nixlore.dev>
References: <40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40380#issuecomment-388644485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40380&attempt_id=55cbc5bb-85c7-4400-bb76-9b2bf8105b07)

Attempted: virtmanager

Partial log (click to expand)
```
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/share/virt-manager/virt-clone: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/share/virt-manager/virt-xml: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/share/virt-manager/virt-manager: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/share/virt-manager/virt-install: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/bin/.virt-convert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/bin/.virt-clone-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/bin/.virt-xml-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/bin/.virt-manager-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1/bin/.virt-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2b9w07ph8arkkb87hbhspziijm4rnr0z-virt-manager-1.5.1...
```
