From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Sat, 19 May 2018 02:48:41 +0000
Message-ID: <40188.c390373180@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-390373180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40188&attempt_id=498d218a-33b6-4408-bbb2-113d17909790)

Attempted: minikube

Partial log (click to expand)
```
make[2]: *** [/build/xen-4.8.3/tools/../tools/Rules.mk:217: subdir-install-firmware] Error 2
make[2]: Leaving directory '/build/xen-4.8.3/tools'
make[1]: *** [/build/xen-4.8.3/tools/../tools/Rules.mk:212: subdirs-install] Error 2
make[1]: Leaving directory '/build/xen-4.8.3/tools'
make: *** [Makefile:101: install-tools] Error 2
builder for '/nix/store/r0nfia59xb8mf4ryfkcf6xk5d2klqmaq-xen-4.8.3.drv' failed with exit code 2
cannot build derivation '/nix/store/xlfzss5lr5caq4k658jkmr8f4anzilyb-libvirt-4.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pbfhp2d2kj959741gvkripvz7j0fkqpm-docker-machine-kvm-0.8.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sg9gpd01sgsvq9ldav0gmqj4www1ykx3-minikube-0.26.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/sg9gpd01sgsvq9ldav0gmqj4www1ykx3-minikube-0.26.1.drv' failed
```
