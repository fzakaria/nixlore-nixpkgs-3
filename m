From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 15:09:44 +0000
Message-ID: <43594.c405280123@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405280123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=0296b002-4ac3-494d-87e4-fef176307bbe)

Attempted: cryptominisat

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3
shrinking /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/bin/cryptominisat5_simple
shrinking /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/bin/cryptominisat5
shrinking /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/lib/libcryptominisat5.so.5.6
shrinking /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/lib/python3.6/site-packages/pycryptosat.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/lib  /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3/bin 
patching script interpreter paths in /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3
checking for references to /tmp/nix-build-cryptominisat-5.6.3.drv-0 in /nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3...
/nix/store/n5jyfa6wvwwdbdk882bb4y60sgzwxcrx-cryptominisat-5.6.3
```
