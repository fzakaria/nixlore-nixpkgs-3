From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 6.14.2 -> 6.14.3, 8.11.2 -> 8.11.3, 9.11.1 -> 9.11.2
Date: Mon, 18 Jun 2018 09:28:24 +0000
Message-ID: <42089.c397995627@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089#issuecomment-397995627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42089&attempt_id=8481652d-ba13-48c9-b43f-259e39abe81c)

Attempted: nodejs-9_x

Partial log (click to expand)
```
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2
shrinking /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/bin/node
gzipping man pages under /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/lib  /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2/bin
patching script interpreter paths in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2
checking for references to /build in /nix/store/b88wq0lpsyvfb799c8gs098c0ifyg2y7-nodejs-9.11.2...
```
