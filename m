From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: 0.0.22 -> 0.0.23
Date: Sun, 20 May 2018 10:38:23 +0000
Message-ID: <40807.c390471906@nixpkgs.nixlore.dev>
In-Reply-To: <40807@nixpkgs.nixlore.dev>
References: <40807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40807#issuecomment-390471906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40807&attempt_id=fb89535c-2fd3-4ee5-9e33-c5e64b360ed1)

Attempted: zeroad

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1icncryfnsfb21dxwyvrk494d0j1si6m-0ad-data-0.0.23
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1icncryfnsfb21dxwyvrk494d0j1si6m-0ad-data-0.0.23
checking for references to /build in /nix/store/1icncryfnsfb21dxwyvrk494d0j1si6m-0ad-data-0.0.23...
cannot build derivation '/nix/store/y6aa5xnzi6pw3axfhn2802z46vgj2a2b-zeroad-0.0.23.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y6aa5xnzi6pw3axfhn2802z46vgj2a2b-zeroad-0.0.23.drv' failed
```
