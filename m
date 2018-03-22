From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-recent: 1.0.3 -> 1.0.4
Date: Thu, 22 Mar 2018 18:46:08 +0000
Message-ID: <37645.c375417158@nixpkgs.nixlore.dev>
In-Reply-To: <37645@nixpkgs.nixlore.dev>
References: <37645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37645#issuecomment-375417158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37645&attempt_id=48072425-fc2d-4dc9-81fa-c94e05626b25)

Attempted: gitAndTools.git-recent

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4/bin
patching script interpreter paths in /nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4
/nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4/bin/.git-recent-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4...
/nix/store/69y6g563pj7gk27hxfnlqy63181zz60d-git-recent-1.0.4
```
