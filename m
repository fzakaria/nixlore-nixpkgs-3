From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix vim plugin patch phase
Date: Mon, 07 May 2018 20:16:37 +0000
Message-ID: <40136.c387190843@nixpkgs.nixlore.dev>
In-Reply-To: <40136@nixpkgs.nixlore.dev>
References: <40136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40136#issuecomment-387190843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40136&attempt_id=df912f63-54cd-4ff9-8572-9a206f1ed443)

Attempted: fzf

Partial log (click to expand)
```
/nix/store/xcqs4gvrjmzmay6w9sdagpqapma7riph-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/xcqs4gvrjmzmay6w9sdagpqapma7riph-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/xcqs4gvrjmzmay6w9sdagpqapma7riph-fzf-0.17.3/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xcqs4gvrjmzmay6w9sdagpqapma7riph-fzf-0.17.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/45s89kii9vv3synj92jgw60jrcawky92-fzf-0.17.3-man
gzipping man pages under /nix/store/45s89kii9vv3synj92jgw60jrcawky92-fzf-0.17.3-man/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/45s89kii9vv3synj92jgw60jrcawky92-fzf-0.17.3-man
checking for references to /build in /nix/store/45s89kii9vv3synj92jgw60jrcawky92-fzf-0.17.3-man...
/nix/store/68vawhhbypnq9f02dr2jd2b9rl8l9q7i-fzf-0.17.3-bin
```
