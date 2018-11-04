From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 04 Nov 2018 17:32:47 +0000
Message-ID: <49327.c435689265@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-435689265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49327&attempt_id=af183aed-4818-47ed-ae3a-53494c2a81ab)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0mm0mnbihqrpvhfryvqwgnkrbh4ry2v-tmux-2.8/bin
patching script interpreter paths in /nix/store/p0mm0mnbihqrpvhfryvqwgnkrbh4ry2v-tmux-2.8
checking for references to /build in /nix/store/p0mm0mnbihqrpvhfryvqwgnkrbh4ry2v-tmux-2.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/zqry8qlqf4lcgm9sdaaa58gxgk4bx2kw-tmux-2.8-man
gzipping man pages under /nix/store/zqry8qlqf4lcgm9sdaaa58gxgk4bx2kw-tmux-2.8-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zqry8qlqf4lcgm9sdaaa58gxgk4bx2kw-tmux-2.8-man
checking for references to /build in /nix/store/zqry8qlqf4lcgm9sdaaa58gxgk4bx2kw-tmux-2.8-man...
/nix/store/p0mm0mnbihqrpvhfryvqwgnkrbh4ry2v-tmux-2.8
```
