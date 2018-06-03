From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.3.2 -> 0.4.0
Date: Sun, 03 Jun 2018 15:41:18 +0000
Message-ID: <41417.c394170777@nixpkgs.nixlore.dev>
In-Reply-To: <41417@nixpkgs.nixlore.dev>
References: <41417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41417#issuecomment-394170777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41417&attempt_id=47602174-ae47-428a-9951-20435030f701)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9dykl31q96ybccxfqhgxwsanz0xnph2-skim-0.4.0/bin
patching script interpreter paths in /nix/store/r9dykl31q96ybccxfqhgxwsanz0xnph2-skim-0.4.0
/nix/store/r9dykl31q96ybccxfqhgxwsanz0xnph2-skim-0.4.0/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/r9dykl31q96ybccxfqhgxwsanz0xnph2-skim-0.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vryfw4lkhm2fv5s44ggnk612bcwyx1hf-skim-0.4.0-vim
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vryfw4lkhm2fv5s44ggnk612bcwyx1hf-skim-0.4.0-vim
checking for references to /build in /nix/store/vryfw4lkhm2fv5s44ggnk612bcwyx1hf-skim-0.4.0-vim...
/nix/store/r9dykl31q96ybccxfqhgxwsanz0xnph2-skim-0.4.0
```
