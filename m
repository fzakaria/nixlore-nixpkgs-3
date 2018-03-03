From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] Add skim and its vim plugin
Date: Sat, 03 Mar 2018 11:33:52 +0000
Message-ID: <33561.c370140718@nixpkgs.nixlore.dev>
In-Reply-To: <33561@nixpkgs.nixlore.dev>
References: <33561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33561#issuecomment-370140718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33561&attempt_id=35aca398-4874-435c-a93d-9a0833630ec4)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2/bin
patching script interpreter paths in /nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2
/nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2/bin/sk-share: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/wfaaabh0v7d2yb3d4rjz975s834zx2fq-skim-0.3.2-vim
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wfaaabh0v7d2yb3d4rjz975s834zx2fq-skim-0.3.2-vim
checking for references to /build in /nix/store/wfaaabh0v7d2yb3d4rjz975s834zx2fq-skim-0.3.2-vim...
/nix/store/w1gn2ck7wasvblx5x9g2dqnay0hsczgl-skim-0.3.2
```
