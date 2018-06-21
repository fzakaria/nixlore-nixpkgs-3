From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.4.1 -> 10.5.0
Date: Thu, 21 Jun 2018 13:20:01 +0000
Message-ID: <42328.c399100869@nixpkgs.nixlore.dev>
In-Reply-To: <42328@nixpkgs.nixlore.dev>
References: <42328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42328#issuecomment-399100869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42328&attempt_id=26c3323b-096c-42ef-8609-af0bcbc47c5d)

Attempted: nodejs-10_x

Partial log (click to expand)
```
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0
shrinking /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0/bin/node
gzipping man pages under /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0/lib  /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0/bin
patching script interpreter paths in /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0
checking for references to /build in /nix/store/dy0vlv7af9sl1hzgggmvi88f5kagf1q6-nodejs-10.5.0...
```
