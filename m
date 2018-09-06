From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 26 -> 28
Date: Thu, 06 Sep 2018 23:43:08 +0000
Message-ID: <46225.c419275888@nixpkgs.nixlore.dev>
In-Reply-To: <46225@nixpkgs.nixlore.dev>
References: <46225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46225#issuecomment-419275888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46225&attempt_id=a65ced95-fcea-42c4-a80c-2428bed816a9)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/lib/ngspice/xtradev.cm
shrinking /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/lib/ngspice/analog.cm
shrinking /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/lib/ngspice/spice2poly.cm
shrinking /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/bin/cmpp
gzipping man pages under /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/lib  /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28/bin
patching script interpreter paths in /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28
checking for references to /build in /nix/store/j44mi7vlmh0zb0hkhkjqrhiyk0v6b78y-libngspice-28...
```
