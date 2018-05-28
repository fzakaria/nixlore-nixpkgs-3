From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 04:44:45 +0000
Message-ID: <41162.c392417771@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392417771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=6045c73b-37e3-4f9c-8378-2e078a0df8d4)

Attempted: coyim, salut_a_toi, weechat, gwyddion, ripser

The following builds were skipped because they don't evaluate on aarch64-linux: uzbl

Partial log (click to expand)
```
symbolically linking /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1/lib/python2.7/site-packages/sat/sat.sh -> /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1/bin/sat
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1/lib  /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1/bin
patching script interpreter paths in /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1
/nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1/lib/python2.7/site-packages/sat/sat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/brf1ldbp9glzbdg1azvfpsb0kq17nrrm-salut-a-toi-0.6.1...
[31;1merror:[0m build of '/nix/store/qjwnap1zahjqx7zwnyw0w1s6p97kv2di-coyim-0.3.7_1.drv' failed
```
