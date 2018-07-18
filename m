From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Wed, 18 Jul 2018 09:50:46 +0000
Message-ID: <43679.c405876236@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-405876236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43679&attempt_id=84cf0136-4d5f-44c4-9b6c-bcf8526ba641)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1
shrinking /nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1/lib/libntl.so.38.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1/lib
patching script interpreter paths in /nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1
checking for references to /build in /nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1...
/nix/store/mnr81n5rqlqylckcr1qxnj9jwr43rxab-ntl-11.2.1
```
