From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 13:14:19 +0000
Message-ID: <43594.c405243107@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405243107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=457adc9a-1e3d-4ffd-b711-50bc4f607578)

Attempted: cryptominisat

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3
shrinking /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/bin/cryptominisat5_simple
shrinking /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/bin/cryptominisat5
shrinking /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/lib/libcryptominisat5.so.5.6
shrinking /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/lib/python3.6/site-packages/pycryptosat.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/lib  /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3/bin 
patching script interpreter paths in /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3
checking for references to /tmp/nix-build-cryptominisat-5.6.3.drv-0 in /nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3...
/nix/store/5dzsf21pyy584nchmq5n2b4qv821iyfm-cryptominisat-5.6.3
```
