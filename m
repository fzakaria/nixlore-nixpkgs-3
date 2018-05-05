From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: 2.7.14 -> 2.7.15 (bugfix + security)
Date: Sat, 05 May 2018 12:47:42 +0000
Message-ID: <40005.c386803403@nixpkgs.nixlore.dev>
In-Reply-To: <40005@nixpkgs.nixlore.dev>
References: <40005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40005#issuecomment-386803403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40005&attempt_id=47b594f8-0c65-4a72-b482-0c587f02d5e2)

Attempted: python

Partial log (click to expand)
```
gzipping man pages under /nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/share/man/
strip is /nix/store/gs3j0m07sw80657l5lkkrgzgi53nh5fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/lib  /nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/bin
patching script interpreter paths in /nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15
/nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
/nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
/nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/ykdxb9bgcw9cryldfsz6yxjkyjayd9ka-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15...
wrong ELF type
/nix/store/zcmk97mzixqfqkkvnjd0dgd3xgbwn0l0-python-2.7.15
```
