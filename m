From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.2 -> 0.2.3
Date: Thu, 08 Mar 2018 17:34:07 +0000
Message-ID: <36541.c371562418@nixpkgs.nixlore.dev>
In-Reply-To: <36541@nixpkgs.nixlore.dev>
References: <36541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36541#issuecomment-371562418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36541&attempt_id=f23633bf-7e34-4440-93e0-ecbd60333979)

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
installing
post-installation fixup
gzipping man pages under /nix/store/jf33dizwf7241c9xky2iy9xf4f6f3w0v-git-secret-0.2.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf33dizwf7241c9xky2iy9xf4f6f3w0v-git-secret-0.2.3/bin
patching script interpreter paths in /nix/store/jf33dizwf7241c9xky2iy9xf4f6f3w0v-git-secret-0.2.3
/nix/store/jf33dizwf7241c9xky2iy9xf4f6f3w0v-git-secret-0.2.3/bin/.git-secret-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/jf33dizwf7241c9xky2iy9xf4f6f3w0v-git-secret-0.2.3
```
