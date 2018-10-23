From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.1 -> 0.5.2
Date: Tue, 23 Oct 2018 08:01:21 +0000
Message-ID: <48859.c432138938@nixpkgs.nixlore.dev>
In-Reply-To: <48859@nixpkgs.nixlore.dev>
References: <48859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48859#issuecomment-432138938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48859&attempt_id=e08ec684-d33d-4d06-b545-adfdd5140b7e)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqxvnv2sjdzr718qr52nqlyw9yaygwbj-skim-0.5.2/bin
patching script interpreter paths in /nix/store/xqxvnv2sjdzr718qr52nqlyw9yaygwbj-skim-0.5.2
/nix/store/xqxvnv2sjdzr718qr52nqlyw9yaygwbj-skim-0.5.2/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xqxvnv2sjdzr718qr52nqlyw9yaygwbj-skim-0.5.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/43gj2yj1jhdy7xnawbvz3dswf60xscgl-skim-0.5.2-vim
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/43gj2yj1jhdy7xnawbvz3dswf60xscgl-skim-0.5.2-vim
checking for references to /build in /nix/store/43gj2yj1jhdy7xnawbvz3dswf60xscgl-skim-0.5.2-vim...
/nix/store/xqxvnv2sjdzr718qr52nqlyw9yaygwbj-skim-0.5.2
```
