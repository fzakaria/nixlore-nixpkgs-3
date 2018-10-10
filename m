From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: 0.9.601 -> 0.9.604
Date: Wed, 10 Oct 2018 22:16:17 +0000
Message-ID: <48177.c428752306@nixpkgs.nixlore.dev>
In-Reply-To: <48177@nixpkgs.nixlore.dev>
References: <48177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48177#issuecomment-428752306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48177&attempt_id=9d39cb66-3171-423f-bc01-74eab1b1e855)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/bin/lollypop
Wrapping program /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/lib  /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/libexec  /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/bin
patching script interpreter paths in /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604
checking for references to /build in /nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604...
wrapping `/nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/bin/.lollypop-wrapped'...
wrapping `/nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604/bin/.lollypop-cli-wrapped'...
/nix/store/2gqvph2ks55d5xv8r0v6ax8d20p3h6y6-lollypop-0.9.604
```
