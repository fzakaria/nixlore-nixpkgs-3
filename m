From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-go: use the correct motion derivation for the dependency
Date: Thu, 15 Nov 2018 02:48:02 +0000
Message-ID: <50381.c438897261@nixpkgs.nixlore.dev>
In-Reply-To: <50381@nixpkgs.nixlore.dev>
References: <50381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50381#issuecomment-438897261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50381&attempt_id=9735bf54-0a22-47cd-af69-719c8a4447f8)

Attempted: go-motion, vimPlugins.vim-go

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/install-vim: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/run-vim: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/test: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/bench-syntax: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/lint: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23/share/vim-plugins/vim-go/scripts/docker-test: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23...
/nix/store/2f0jpcsdk5w53c0riipf2k63lbb542fg-motion-unstable-2018-04-09-bin
/nix/store/mnr063f2dgp3sm1n0bj86gr4210wi12q-vimplugin-vim-go-2018-10-23
```
