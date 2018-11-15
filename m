From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.sensible: hardcode the path of reattach-to-user-namespace
Date: Thu, 15 Nov 2018 03:50:57 +0000
Message-ID: <50385.c438907824@nixpkgs.nixlore.dev>
In-Reply-To: <50385@nixpkgs.nixlore.dev>
References: <50385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50385#issuecomment-438907824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50385&attempt_id=b1b13f10-5f46-4064-9659-f2aa1aeefb1b)

Attempted: tmuxPlugins.sensible

Partial log (click to expand)
```
source root is tmux-sensible-e91b178
patching sources
configuring
building
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5qqccizcmkc1ng4k3zb2yb0fzb2gprr4-tmuxplugin-sensible
/nix/store/5qqccizcmkc1ng4k3zb2yb0fzb2gprr4-tmuxplugin-sensible/share/tmux-plugins/sensible/sensible.tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/5qqccizcmkc1ng4k3zb2yb0fzb2gprr4-tmuxplugin-sensible
```
