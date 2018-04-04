From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.0.1
Date: Wed, 04 Apr 2018 14:29:36 +0000
Message-ID: <38433.c378620006@nixpkgs.nixlore.dev>
In-Reply-To: <38433@nixpkgs.nixlore.dev>
References: <38433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38433#issuecomment-378620006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38433&attempt_id=fadc384e-c018-4609-8d8b-bf2b4a2e4e48)

Attempted: nixos-shell

Partial log (click to expand)
```
install -D bin/nixos-shell /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1/bin/nixos-shell
install -D share/nixos-shell/nixos-shell.nix /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1/share/nixos-shell/nixos-shell.nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1/bin
patching script interpreter paths in /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1
/nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1/bin/nixos-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1...
/nix/store/7n3swcy3dr96l9nsyd3l3bvf9qljpkyq-nixos-shell-0.0.1
```
