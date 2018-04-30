From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-02-09 -> 2018-04-28 (~= 1.0.2)
Date: Mon, 30 Apr 2018 16:19:22 +0000
Message-ID: <39723.c385449906@nixpkgs.nixlore.dev>
In-Reply-To: <39723@nixpkgs.nixlore.dev>
References: <39723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39723#issuecomment-385449906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39723&attempt_id=f55205c9-6c60-40fe-beff-d0202a93c020)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/2k0jla5aj914hyp5qf3qw3mh77a1dys7-gllvm-2018-04-28
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2k0jla5aj914hyp5qf3qw3mh77a1dys7-gllvm-2018-04-28
/nix/store/2k0jla5aj914hyp5qf3qw3mh77a1dys7-gllvm-2018-04-28/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -x"
checking for references to /build in /nix/store/2k0jla5aj914hyp5qf3qw3mh77a1dys7-gllvm-2018-04-28...
/nix/store/vpiv454zllxyl3bjbclpqz8wx6aj6mm2-gllvm-2018-04-28-bin
```
