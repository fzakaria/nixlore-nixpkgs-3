From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.17.3 -> 0.17.4
Date: Wed, 13 Jun 2018 22:32:11 +0000
Message-ID: <41949.c397109067@nixpkgs.nixlore.dev>
In-Reply-To: <41949@nixpkgs.nixlore.dev>
References: <41949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41949#issuecomment-397109067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41949&attempt_id=a1ff5655-6c4b-4382-a9b3-0d28ae9572df)

Attempted: fzf

Partial log (click to expand)
```
/nix/store/bn6glp3dbs8zc0h99rs4qha9d56dq225-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/bn6glp3dbs8zc0h99rs4qha9d56dq225-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/bn6glp3dbs8zc0h99rs4qha9d56dq225-fzf-0.17.4/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bn6glp3dbs8zc0h99rs4qha9d56dq225-fzf-0.17.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/x1x0gjy5ydmqzw10g300xpf5zic8w13n-fzf-0.17.4-man
gzipping man pages under /nix/store/x1x0gjy5ydmqzw10g300xpf5zic8w13n-fzf-0.17.4-man/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x1x0gjy5ydmqzw10g300xpf5zic8w13n-fzf-0.17.4-man
checking for references to /build in /nix/store/x1x0gjy5ydmqzw10g300xpf5zic8w13n-fzf-0.17.4-man...
/nix/store/pck97wwsy078y2k5qlp96k0an3yd71rm-fzf-0.17.4-bin
```
