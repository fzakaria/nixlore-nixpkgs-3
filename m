From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 13:14:24 +0000
Message-ID: <43594.c405243135@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405243135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=9f01f179-ad8f-47d4-8e6e-88f8771388de)

Attempted: cryptominisat

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3
shrinking /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/bin/cryptominisat5
shrinking /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/bin/cryptominisat5_simple
shrinking /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/lib/python3.6/site-packages/pycryptosat.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/lib/libcryptominisat5.so.5.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/lib  /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3/bin
patching script interpreter paths in /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3
checking for references to /build in /nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3...
/nix/store/d45vwirsvn3lizr9bb1wwqzb9q739q7m-cryptominisat-5.6.3
```
