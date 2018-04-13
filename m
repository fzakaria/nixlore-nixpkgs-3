From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-vim: init at 2018-03-27
Date: Fri, 13 Apr 2018 13:55:46 +0000
Message-ID: <38901.c381143186@nixpkgs.nixlore.dev>
In-Reply-To: <38901@nixpkgs.nixlore.dev>
References: <38901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38901#issuecomment-381143186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38901&attempt_id=538676da-3411-48bb-8f90-d5fb19452025)

Attempted: vimPlugins.julia-vim

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zhzq2w73s8x9b2yhqp5f3lmkfnlxphkj-vimplugin-julia-vim-2018-03-27
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zhzq2w73s8x9b2yhqp5f3lmkfnlxphkj-vimplugin-julia-vim-2018-03-27
checking for references to /build in /nix/store/zhzq2w73s8x9b2yhqp5f3lmkfnlxphkj-vimplugin-julia-vim-2018-03-27...
/nix/store/zhzq2w73s8x9b2yhqp5f3lmkfnlxphkj-vimplugin-julia-vim-2018-03-27
```
