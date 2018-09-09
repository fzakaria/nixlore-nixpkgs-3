From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.8 -> 3.0
Date: Sun, 09 Sep 2018 21:30:55 +0000
Message-ID: <46444.c419746406@nixpkgs.nixlore.dev>
In-Reply-To: <46444@nixpkgs.nixlore.dev>
References: <46444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46444#issuecomment-419746406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46444&attempt_id=f3907661-ca1b-41a0-8ec5-9327294ffd93)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/01ndywlf2jlbjjjrzbc4h10jb9hzwvsp-nano-3.0/bin/nano
gzipping man pages under /nix/store/01ndywlf2jlbjjjrzbc4h10jb9hzwvsp-nano-3.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/01ndywlf2jlbjjjrzbc4h10jb9hzwvsp-nano-3.0/bin
patching script interpreter paths in /nix/store/01ndywlf2jlbjjjrzbc4h10jb9hzwvsp-nano-3.0
checking for references to /build in /nix/store/01ndywlf2jlbjjjrzbc4h10jb9hzwvsp-nano-3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/lq6k98gckchkj5rq8dhx902b9sy6cv4y-nano-3.0-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lq6k98gckchkj5rq8dhx902b9sy6cv4y-nano-3.0-info
checking for references to /build in /nix/store/lq6k98gckchkj5rq8dhx902b9sy6cv4y-nano-3.0-info...
```
