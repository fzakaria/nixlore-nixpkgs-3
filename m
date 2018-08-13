From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: last major updates before branch off
Date: Mon, 13 Aug 2018 11:16:46 +0000
Message-ID: <44973.c412485388@nixpkgs.nixlore.dev>
In-Reply-To: <44973@nixpkgs.nixlore.dev>
References: <44973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44973#issuecomment-412485388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44973&attempt_id=952fbfa7-01f7-44c6-bd56-28d277e7147f)

Attempted: python

Partial log (click to expand)
```
gzipping man pages under /nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/share/man/
strip is /nix/store/ibqlkz3g28vg3xzdjdvzdll722xc0ps9-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/lib  /nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/bin
patching script interpreter paths in /nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15
/nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/49qnwaksx7ngwdd1q6kljnmpix5yvwk1-bash-4.4-p23/bin/sh"
/nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/49qnwaksx7ngwdd1q6kljnmpix5yvwk1-bash-4.4-p23/bin/sh"
/nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/49qnwaksx7ngwdd1q6kljnmpix5yvwk1-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15...
wrong ELF type
/nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15
```
