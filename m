From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutelyst: 2.4.1 -> 2.5.1
Date: Thu, 09 Aug 2018 03:42:55 +0000
Message-ID: <44790.c411627161@nixpkgs.nixlore.dev>
In-Reply-To: <44790@nixpkgs.nixlore.dev>
References: <44790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44790#issuecomment-411627161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44790&attempt_id=4c43102e-cd40-4d8f-849e-2ef58008aa09)

Attempted: cutelyst

Partial log (click to expand)
```
shrinking /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib/libCutelyst2Qt5ViewGrantlee.so.2.5.1
shrinking /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib/libCutelyst2Qt5Session.so.2.5.1
shrinking /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib/libCutelyst2Qt5.so.2.5.1
gzipping man pages under /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib  /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/bin
patching script interpreter paths in /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1
checking for references to /build in /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1...
postPatchMkspecs
/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1
```
