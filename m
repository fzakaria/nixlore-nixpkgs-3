From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: use go 1.9 instead of 1.10
Date: Fri, 16 Mar 2018 11:25:37 +0000
Message-ID: <37164.c373685535@nixpkgs.nixlore.dev>
In-Reply-To: <37164@nixpkgs.nixlore.dev>
References: <37164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37164#issuecomment-373685535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37164&attempt_id=cdd64d55-9a02-4031-84d3-57702a354f1b)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6hpyi2fwnfld2mp5mm8qgyyiq4vzqid8-kubernetes-1.9.1-man
checking for references to /build in /nix/store/6hpyi2fwnfld2mp5mm8qgyyiq4vzqid8-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/k3li8wxs39zqjfdyainf0gk0ql4wprb9-kubernetes-1.9.1-pause
shrinking /nix/store/k3li8wxs39zqjfdyainf0gk0ql4wprb9-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3li8wxs39zqjfdyainf0gk0ql4wprb9-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/k3li8wxs39zqjfdyainf0gk0ql4wprb9-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/k3li8wxs39zqjfdyainf0gk0ql4wprb9-kubernetes-1.9.1-pause...
/nix/store/smbfdn7a8c7jjhxx07s6rp7sc9gj4lgm-kubernetes-1.9.1
```
