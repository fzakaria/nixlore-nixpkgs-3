From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 09 Jul 2018 21:05:32 +0000
Message-ID: <42894.c403620194@nixpkgs.nixlore.dev>
In-Reply-To: <42894@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#issuecomment-403620194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42894&attempt_id=e8930aed-5706-44ad-bf98-431e0dc31d65)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/lib  /nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/bin
patching script interpreter paths in /nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0
/nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/lib/python3.7/config-3.7m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/lib/python3.7/config-3.7m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0...
wrong ELF type
/nix/store/1lzzq8lz2637c9lck3mcgdrqhwldjhja-python3-3.7.0
```
