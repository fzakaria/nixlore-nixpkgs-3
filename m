From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 01:28:43 +0000
Message-ID: <35680.c368713858@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368713858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=d4c7e86c-4a16-4e61-9f6c-95e717c36232)

Partial log (click to expand)
```
gzipping man pages under /nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/lib  /nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/bin
patching script interpreter paths in /nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/lib/python2.7/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/j6w0s3b8xvbhknn4fnw09l13cc70xrb4-bash-4.4-p12/bin/sh"
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/lib/python2.7/config/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/j6w0s3b8xvbhknn4fnw09l13cc70xrb4-bash-4.4-p12/bin/sh"
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14/lib/python2.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/j6w0s3b8xvbhknn4fnw09l13cc70xrb4-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14...
wrong ELF type
/nix/store/35d2lnj51kh6rprp8277zjk26pqawb3l-python-2.7.14
```
