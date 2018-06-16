From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LanguageClient-neovim : 2018-03-6 -> 2018-06-12
Date: Sat, 16 Jun 2018 12:06:09 +0000
Message-ID: <42072.c397807933@nixpkgs.nixlore.dev>
In-Reply-To: <42072@nixpkgs.nixlore.dev>
References: <42072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42072#issuecomment-397807933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42072&attempt_id=f90cf7de-3d58-45a1-b2d8-386c58f16d87)

Attempted: vimPlugins.LanguageClient-neovim

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12
/nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/wrapper-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/tests/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/install.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12/share/vim-plugins/LanguageClient-neovim/ci/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12...
/nix/store/8klclvc1kqwz1cra8zm5bk206901jgyl-vimplugin-LanguageClient-neovim-2018-06-12
```
