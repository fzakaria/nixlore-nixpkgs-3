From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Mon, 28 May 2018 12:16:56 +0000
Message-ID: <39555.c392511762@nixpkgs.nixlore.dev>
In-Reply-To: <39555@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#issuecomment-392511762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39555&attempt_id=3bfb3e70-3245-4367-ad2b-2c5329cc9aa4)

Attempted: python

Partial log (click to expand)
```
shrinking /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/lib/python2.7/lib-dynload/_locale.so
gzipping man pages under /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/lib  /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/bin
patching script interpreter paths in /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15
/nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/k87hjw6klpxg957mllvh7zvr14hw2v1w-python-2.7.15...
wrong ELF type
```
