From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clingo: fix URL
Date: Mon, 12 Mar 2018 17:28:46 +0000
Message-ID: <36871.c372394502@nixpkgs.nixlore.dev>
In-Reply-To: <36871@nixpkgs.nixlore.dev>
References: <36871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36871#issuecomment-372394502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36871&attempt_id=50fb44a6-bc9a-4423-9e38-1a7d3a7064e6)

Attempted: clingo

Partial log (click to expand)
```
-- Installing: /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/include/clingo.hh
-- Installing: /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/include/clingo.h
-- Installing: /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/bin/reify
-- Installing: /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/bin/gringo
-- Installing: /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/bin/clingo
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/lib  /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2/bin
patching script interpreter paths in /nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2
/nix/store/iry7xkqq2mw9mvyyzxy27a5778x07zxn-clingo-5.2.2
```
