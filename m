From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-gitgutter: 2017-11-01 -> 2018-02-26
Date: Tue, 27 Feb 2018 12:16:37 +0000
Message-ID: <35838.c368855126@nixpkgs.nixlore.dev>
In-Reply-To: <35838@nixpkgs.nixlore.dev>
References: <35838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35838#issuecomment-368855126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35838&attempt_id=ce3ae2c0-f12e-43e4-b182-3baee2ee40e4)

Partial log (click to expand)
```
source root is vim-gitgutter-e512d3a
patching sources
configuring
building
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kxps194pcb8cqqd1xixfaqgsb5zcc1yz-vimplugin-vim-gitgutter-2018-02-26
/nix/store/kxps194pcb8cqqd1xixfaqgsb5zcc1yz-vimplugin-vim-gitgutter-2018-02-26/share/vim-plugins/vim-gitgutter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/kxps194pcb8cqqd1xixfaqgsb5zcc1yz-vimplugin-vim-gitgutter-2018-02-26
```
