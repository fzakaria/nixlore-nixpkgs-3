From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.5.4 -> 2.6.0
Date: Wed, 11 Jul 2018 03:27:11 +0000
Message-ID: <43314.c404033335@nixpkgs.nixlore.dev>
In-Reply-To: <43314@nixpkgs.nixlore.dev>
References: <43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43314#issuecomment-404033335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43314&attempt_id=2ea5f7ff-9f77-419e-a99e-95ccce9d75ec)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/lib/libyices.so.2.6.0
shrinking /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/bin/yices-smt
shrinking /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/bin/yices-sat
shrinking /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/bin/yices
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/lib  /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0/bin
patching script interpreter paths in /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0
checking for references to /build in /nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0...
/nix/store/sg714r59jkk1y1l44b7w2rva9phybf6s-yices-2.6.0
```
