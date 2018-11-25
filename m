From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim plugins: fix for multiple clang outputs, use clang 6.0
Date: Sun, 25 Nov 2018 14:37:34 +0000
Message-ID: <47171.c441445164@nixpkgs.nixlore.dev>
In-Reply-To: <47171@nixpkgs.nixlore.dev>
References: <47171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47171#issuecomment-441445164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47171&attempt_id=e07dab08-de36-46e6-9e6e-3213ae101af2)

Attempted: vimPlugins.clang_complete, vimPlugins.clighter8, vimPlugins.haskell-vim

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g29pfjq2fih4ds4mh6gzpddlmyn107wk-vimplugin-clang_complete-2018-09-19
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g29pfjq2fih4ds4mh6gzpddlmyn107wk-vimplugin-clang_complete-2018-09-19
checking for references to /build in /nix/store/g29pfjq2fih4ds4mh6gzpddlmyn107wk-vimplugin-clang_complete-2018-09-19...
/nix/store/g29pfjq2fih4ds4mh6gzpddlmyn107wk-vimplugin-clang_complete-2018-09-19
/nix/store/qddjffhin1l51w5dm3k4ia13d8prqmgr-vimplugin-clighter8-2018-07-25
/nix/store/jb79grhzxg5v0569v7zjg7jrvccpfpb7-vimplugin-haskell-vim-2018-05-22
```
