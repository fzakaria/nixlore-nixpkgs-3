From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Thu, 27 Sep 2018 17:13:09 +0000
Message-ID: <47311.c425171571@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425171571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47311&attempt_id=06e46f74-64f6-4206-9c2b-6c240ade9a1b)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5
shrinking /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5/lib/ocaml/4.06.1/site-lib/git/git.cmxs
shrinking /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5/lib/ocaml/4.06.1/site-lib/git/top/git_top.cmxs
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5/lib
patching script interpreter paths in /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5
checking for references to /build in /nix/store/cz4l2h345bj8gfq9sa5f5syl0ry4lfcx-ocaml4.06.1-git-1.11.5...
cannot build derivation '/nix/store/rqy0j2x96j4y4zryy83rv09yswf4xhbn-ocaml4.06.1-git-http-1.11.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gvk2zkx6mhkcjh99q5c2cas4a6k7vgzs-ocaml4.06.1-git-unix-1.11.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/gvk2zkx6mhkcjh99q5c2cas4a6k7vgzs-ocaml4.06.1-git-unix-1.11.5.drv' failed
```
