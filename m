From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-qml: init at 2018-07-22
Date: Sun, 19 Aug 2018 11:14:54 +0000
Message-ID: <45310.c414120450@nixpkgs.nixlore.dev>
In-Reply-To: <45310@nixpkgs.nixlore.dev>
References: <45310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45310#issuecomment-414120450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45310&attempt_id=636999c0-7ceb-4b70-87d5-46167e10c1e4)

Attempted: vimPlugins.vim-qml

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sfzm6mb053hzmp41ayjy7c3dm3yfn99d-vimplugin-vim-qml-2018-07-22
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sfzm6mb053hzmp41ayjy7c3dm3yfn99d-vimplugin-vim-qml-2018-07-22
/nix/store/sfzm6mb053hzmp41ayjy7c3dm3yfn99d-vimplugin-vim-qml-2018-07-22/share/vim-plugins/vim-qml/bin/update_contributors.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sfzm6mb053hzmp41ayjy7c3dm3yfn99d-vimplugin-vim-qml-2018-07-22...
/nix/store/sfzm6mb053hzmp41ayjy7c3dm3yfn99d-vimplugin-vim-qml-2018-07-22
```
