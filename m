From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 6.14.2 -> 6.14.3, 8.11.2 -> 8.11.3, 9.11.1 -> 9.11.2
Date: Mon, 18 Jun 2018 09:00:06 +0000
Message-ID: <42089.c397987924@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089#issuecomment-397987924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42089&attempt_id=aa04c8b9-0b6e-4178-9a59-9062ed6eb251)

Attempted: nodejs-6_x, nodejs-8_x, nodejs-9_x

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2
shrinking /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/bin/node
gzipping man pages under /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/lib  /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/bin
patching script interpreter paths in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2
checking for references to /build in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2...
/nix/store/ngn0qbni7bay7zhgyiwk083nlfbd1jp6-nodejs-6.14.3
/nix/store/6lkmyqiiyfbfapz2wd6bb2242lfrd5lq-nodejs-8.11.3
/nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2
```
