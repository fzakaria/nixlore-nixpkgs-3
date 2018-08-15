From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 10:40:23 +0000
Message-ID: <45055.c413160370@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#issuecomment-413160370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45055&attempt_id=6e6e235f-0b5e-4a9f-8c69-bece830be297)

Attempted: slack-cli

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli/bin
patching script interpreter paths in /nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli
/nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli/bin/.slack-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli...
/nix/store/hh1mgxj8cslswrx7rd3q212v86xwl27v-slack-cli
```
