From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sat, 10 Nov 2018 00:54:44 +0000
Message-ID: <50096.c437541373@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-437541373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=8aab4d63-4c1a-45cb-8e66-db3d76a0f378)

Attempted: heroku

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2/bin
patching script interpreter paths in /nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2
/nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2/share/heroku/bin/heroku: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2/share/heroku/node_modules/heroku-cli-util/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2/share/heroku/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2/share/heroku/node_modules/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/avfsab50xa3ycxi1rl1pqjpfyqmmxlf3-heroku-7.18.2
```
