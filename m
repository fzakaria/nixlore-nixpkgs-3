From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librepcb-unstable: 2017-12-29 -> 2018-06-28
Date: Sat, 30 Jun 2018 11:50:01 +0000
Message-ID: <42786.c401536143@nixpkgs.nixlore.dev>
In-Reply-To: <42786@nixpkgs.nixlore.dev>
References: <42786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42786#issuecomment-401536143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42786&attempt_id=3148b732-9dc0-42e1-bc2d-fdefc728d9ce)

Attempted: librepcb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628
shrinking /nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628/bin/librepcb
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628/bin
patching script interpreter paths in /nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628
checking for references to /build in /nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628...
postPatchMkspecs
postPatchMkspecs
/nix/store/9r9zg7f8r5zwzh7rnff5hzljsz8l9z8v-librepcb-20180628
```
