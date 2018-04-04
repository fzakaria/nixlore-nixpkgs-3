From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Wed, 04 Apr 2018 10:47:32 +0000
Message-ID: <38228.c378558790@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-378558790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=8a33e143-3f28-4977-af9e-271808d7908a)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/83lx1hbaz0pr0xwd8cjhnpf1snrkl20n-kubernetes-1.9.1-man
checking for references to /build in /nix/store/83lx1hbaz0pr0xwd8cjhnpf1snrkl20n-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/gzvg7j6bsg2485sdpf02fdd2lncjl1dc-kubernetes-1.9.1-pause
shrinking /nix/store/gzvg7j6bsg2485sdpf02fdd2lncjl1dc-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzvg7j6bsg2485sdpf02fdd2lncjl1dc-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/gzvg7j6bsg2485sdpf02fdd2lncjl1dc-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/gzvg7j6bsg2485sdpf02fdd2lncjl1dc-kubernetes-1.9.1-pause...
/nix/store/w1q635ksc9vyf0x7n44cksym51nmhpyf-kubernetes-1.9.1
```
