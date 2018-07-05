From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.5.0 -> 10.6.0
Date: Thu, 05 Jul 2018 07:19:43 +0000
Message-ID: <43063.c402628584@nixpkgs.nixlore.dev>
In-Reply-To: <43063@nixpkgs.nixlore.dev>
References: <43063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43063#issuecomment-402628584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43063&attempt_id=dbb7ce05-b2dd-4e73-999a-31cd4a0b7333)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0
shrinking /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0/bin/node
gzipping man pages under /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0/lib  /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0/bin
patching script interpreter paths in /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0
checking for references to /build in /nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0...
/nix/store/9nlm27cjra9p8j26kdrj2caggpa8q3kk-nodejs-10.6.0
```
