From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 05 Sep 2018 09:13:00 +0000
Message-ID: <45670.c418658619@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-418658619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=3740da59-39fe-41eb-838f-93e4503875e5)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pa11xijs2ljd7m0kipswvlhhiy68s8yy-kubernetes-1.11.2-man
checking for references to /build in /nix/store/pa11xijs2ljd7m0kipswvlhhiy68s8yy-kubernetes-1.11.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1yfgpql174330c04vd3vdqwsj21n1chf-kubernetes-1.11.2-pause
shrinking /nix/store/1yfgpql174330c04vd3vdqwsj21n1chf-kubernetes-1.11.2-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1yfgpql174330c04vd3vdqwsj21n1chf-kubernetes-1.11.2-pause/bin
patching script interpreter paths in /nix/store/1yfgpql174330c04vd3vdqwsj21n1chf-kubernetes-1.11.2-pause
checking for references to /build in /nix/store/1yfgpql174330c04vd3vdqwsj21n1chf-kubernetes-1.11.2-pause...
/nix/store/sb3jvydhf2i0irwgrl6sk76lxp1vfaxj-kubernetes-1.11.2
```
