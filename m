From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.17.3 -> 0.17.4
Date: Wed, 13 Jun 2018 22:17:53 +0000
Message-ID: <41949.c397105670@nixpkgs.nixlore.dev>
In-Reply-To: <41949@nixpkgs.nixlore.dev>
References: <41949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41949#issuecomment-397105670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41949&attempt_id=dbb0b6ff-be14-4b64-9c61-cd6bc12df804)

Attempted: fzf

Partial log (click to expand)
```
/nix/store/49c1v153j9qhqp5cm0ksabzy1fjbshnq-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/49c1v153j9qhqp5cm0ksabzy1fjbshnq-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/49c1v153j9qhqp5cm0ksabzy1fjbshnq-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/49c1v153j9qhqp5cm0ksabzy1fjbshnq-fzf-0.17.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/f6f1ja6p3kcmk188qa925v7dfi2qx22h-fzf-0.17.4-man
gzipping man pages under /nix/store/f6f1ja6p3kcmk188qa925v7dfi2qx22h-fzf-0.17.4-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f6f1ja6p3kcmk188qa925v7dfi2qx22h-fzf-0.17.4-man
checking for references to /build in /nix/store/f6f1ja6p3kcmk188qa925v7dfi2qx22h-fzf-0.17.4-man...
/nix/store/yqdfk9hvifjmd1802zs8hj9g0wfz6nvd-fzf-0.17.4-bin
```
