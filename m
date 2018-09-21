From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.1 -> 3.2
Date: Fri, 21 Sep 2018 00:41:33 +0000
Message-ID: <47087.c423377847@nixpkgs.nixlore.dev>
In-Reply-To: <47087@nixpkgs.nixlore.dev>
References: <47087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47087#issuecomment-423377847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47087&attempt_id=82173473-1268-4bfe-80df-f850f488c81a)

Attempted: dmidecode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2
shrinking /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2/sbin/dmidecode
gzipping man pages under /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2/sbin
patching script interpreter paths in /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2
checking for references to /build in /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2...
moving /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2/sbin/* to /nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2/bin
/nix/store/dakmqkn4qnm4704z3fpw0gl29505xnvm-dmidecode-3.2
```
