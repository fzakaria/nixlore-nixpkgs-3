From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.13 -> 0.4.14
Date: Fri, 13 Apr 2018 04:33:50 +0000
Message-ID: <38828.c381020309@nixpkgs.nixlore.dev>
In-Reply-To: <38828@nixpkgs.nixlore.dev>
References: <38828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38828#issuecomment-381020309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38828&attempt_id=63c2632c-5e9c-4c4b-8c33-3dad7188f35f)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/ipns-republish: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/check_go_version: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/test-go-fmt: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/check_gx_program: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/graphmd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/bin/circle.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/plugin/plugins/gen_main.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/plugin/loader/preload.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/plql8gf8x04bk62431vh0wzn125rf395-ipfs-0.4.14...
/nix/store/gmh7f5xnsjsmi4n12zz08gpn564wblc9-ipfs-0.4.14-bin
```
