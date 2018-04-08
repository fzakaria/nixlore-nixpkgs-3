From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.27.1 -> 0.28.3
Date: Sun, 08 Apr 2018 01:41:47 +0000
Message-ID: <38585.c379512142@nixpkgs.nixlore.dev>
In-Reply-To: <38585@nixpkgs.nixlore.dev>
References: <38585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38585#issuecomment-379512142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38585&attempt_id=d127e95f-e583-457c-93ed-0e0bbc625f81)

Attempted: cmark

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3
shrinking /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3/bin/cmark
shrinking /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3/lib/libcmark.so.0.28.3
gzipping man pages under /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3/lib  /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3/bin
patching script interpreter paths in /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3
checking for references to /build in /nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3...
/nix/store/ws8c9r62c7wsas7kj1v0svfs57d53dvv-cmark-0.28.3
```
