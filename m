From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Mon, 28 May 2018 12:27:13 +0000
Message-ID: <39555.c392513868@nixpkgs.nixlore.dev>
In-Reply-To: <39555@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#issuecomment-392513868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39555&attempt_id=72899ab5-7b1d-48e2-8708-dfed03f09f19)

Attempted: python

Partial log (click to expand)
```
gzipping man pages under /nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/lib  /nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/bin
patching script interpreter paths in /nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15
/nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15...
wrong ELF type
/nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15
```
