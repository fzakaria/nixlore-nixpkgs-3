From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.35 -> 0.36
Date: Thu, 29 Mar 2018 16:05:48 +0000
Message-ID: <38048.c377285557@nixpkgs.nixlore.dev>
In-Reply-To: <38048@nixpkgs.nixlore.dev>
References: <38048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38048#issuecomment-377285557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38048&attempt_id=7f764873-9609-471f-a74f-8dcff2e33c22)

Attempted: spectre-meltdown-checker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36/lib  /nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36/bin
patching script interpreter paths in /nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36
/nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36...
/nix/store/kyl58s2x68c0ml78dh9fshgd3sjpy5qz-spectre-meltdown-checker-0.36
```
