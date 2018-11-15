From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.sensible: hardcode the path of reattach-to-user-namespace
Date: Thu, 15 Nov 2018 03:50:59 +0000
Message-ID: <50385.c438907832@nixpkgs.nixlore.dev>
In-Reply-To: <50385@nixpkgs.nixlore.dev>
References: <50385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50385#issuecomment-438907832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50385&attempt_id=87aa5f75-1415-4477-ace7-b21f1c411798)

Attempted: tmuxPlugins.sensible

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pj0lbpj062rbx6wfmpgjmf2x3jk7v4s-tmuxplugin-sensible
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8pj0lbpj062rbx6wfmpgjmf2x3jk7v4s-tmuxplugin-sensible
/nix/store/8pj0lbpj062rbx6wfmpgjmf2x3jk7v4s-tmuxplugin-sensible/share/tmux-plugins/sensible/sensible.tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8pj0lbpj062rbx6wfmpgjmf2x3jk7v4s-tmuxplugin-sensible...
/nix/store/8pj0lbpj062rbx6wfmpgjmf2x3jk7v4s-tmuxplugin-sensible
```
