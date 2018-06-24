From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 10:45:44 +0000
Message-ID: <42520.c399747124@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399747124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=01497f38-99e1-4e03-95b8-ee7937085f47)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2n5jc97b74yd6mraq010m6xfiyfpafg6-kubernetes-1.9.8-man
checking for references to /build in /nix/store/2n5jc97b74yd6mraq010m6xfiyfpafg6-kubernetes-1.9.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/chd0dwvi7xsq0hr8lvp3262mxsg67746-kubernetes-1.9.8-pause
shrinking /nix/store/chd0dwvi7xsq0hr8lvp3262mxsg67746-kubernetes-1.9.8-pause/bin/pause
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/chd0dwvi7xsq0hr8lvp3262mxsg67746-kubernetes-1.9.8-pause/bin
patching script interpreter paths in /nix/store/chd0dwvi7xsq0hr8lvp3262mxsg67746-kubernetes-1.9.8-pause
checking for references to /build in /nix/store/chd0dwvi7xsq0hr8lvp3262mxsg67746-kubernetes-1.9.8-pause...
/nix/store/7yhcw1r6xlj1wg7hab4m5qqdh9rykadf-kubernetes-1.9.8
```
