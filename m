From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sat, 17 Nov 2018 22:44:28 +0000
Message-ID: <50527.c439653060@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439653060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=6d9722c5-7c26-469f-a9cf-c9bbb2d05fb1)

Attempted: glib, ninja

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev/lib  /nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev/bin
patching script interpreter paths in /nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev
/nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev/bin/glib-gettextize: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev/bin/gdbus-codegen: interpreter directive changed from "/usr/bin/env /nix/store/bvzs2rgp66nk5fgna8ilvln8pa0p0jcn-python-2.7.15/bin/python" to "/nix/store/bvzs2rgp66nk5fgna8ilvln8pa0p0jcn-python-2.7.15/bin/python"
checking for references to /build/ in /nix/store/d14iwxq31f52awsh1bqsvlf4m4wqh2by-glib-2.56.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c6rmg4ys7lgbq9dmadmf23ghmjn9pl1d-glib-2.56.0-devdoc
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c6rmg4ys7lgbq9dmadmf23ghmjn9pl1d-glib-2.56.0-devdoc
checking for references to /build/ in /nix/store/c6rmg4ys7lgbq9dmadmf23ghmjn9pl1d-glib-2.56.0-devdoc...
```
