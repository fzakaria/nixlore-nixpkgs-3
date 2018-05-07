From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix vim plugin patch phase
Date: Mon, 07 May 2018 21:05:04 +0000
Message-ID: <40136.c387206225@nixpkgs.nixlore.dev>
In-Reply-To: <40136@nixpkgs.nixlore.dev>
References: <40136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40136#issuecomment-387206225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40136&attempt_id=f87f1a6e-87ed-47e3-b930-14092c3021ac)

Attempted: fzf

Partial log (click to expand)
```
/nix/store/x8dp8j6qknlmk0by271gqd1ww0si44g3-fzf-0.17.3-bin/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wh2vi593nx2jhzcxx3nhzx00mrqd41y3-fzf-0.17.3
/nix/store/wh2vi593nx2jhzcxx3nhzx00mrqd41y3-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/wh2vi593nx2jhzcxx3nhzx00mrqd41y3-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/wh2vi593nx2jhzcxx3nhzx00mrqd41y3-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
gzipping man pages under /nix/store/8saq70n5x99qhfyddx1gpphksc2ja1v6-fzf-0.17.3-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8saq70n5x99qhfyddx1gpphksc2ja1v6-fzf-0.17.3-man
/nix/store/x8dp8j6qknlmk0by271gqd1ww0si44g3-fzf-0.17.3-bin
```
