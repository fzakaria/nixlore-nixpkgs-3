From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-plugins: fix the fzf-tmux-url derivation
Date: Mon, 06 Aug 2018 18:35:24 +0000
Message-ID: <44559.c410808404@nixpkgs.nixlore.dev>
In-Reply-To: <44559@nixpkgs.nixlore.dev>
References: <44559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44559#issuecomment-410808404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44559&attempt_id=ae1f924e-6b65-4c3a-acdf-eb466bc0bbfa)

Attempted: tmuxPlugins.fzf-tmux-url

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url
/nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url/share/tmux-plugins/fzf-tmux-url/fzf-url.tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url/share/tmux-plugins/fzf-tmux-url/fzf-url.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url...
/nix/store/8pd0w2w8kf43smk0c2r09jk5qpiimxd6-tmuxplugin-fzf-tmux-url
```
