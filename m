From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pvlib: init at 0.5.2
Date: Thu, 07 Jun 2018 10:08:27 +0000
Message-ID: <41562.c395367252@nixpkgs.nixlore.dev>
In-Reply-To: <41562@nixpkgs.nixlore.dev>
References: <41562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41562#issuecomment-395367252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41562&attempt_id=32c27dfb-6426-4981-8896-c1895ce7daef)

Attempted: python2.pkgs.pvlib, python3.pkgs.pvlib

Partial log (click to expand)
```
acquired Global_A
building of '/nix/store/29h5im265mc174afsf4qza8iqzv0svq0-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
building of '/nix/store/zh4vgh550i8iypbhi305wavx1xdkcrv2-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lprsmq4x0a4xgqgjgc0aw6njj9fznx0l-python2.7-tables-3.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/042y67vqlvxbf7viy23j55wpgjv20yiy-python3.6-tables-3.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a73xddy4gh4rq4b9x45x51960y9v0f31-python2.7-pandas-0.22.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5fgsl6jcxyjz3fz5n3m3waysil64gi9k-python3.6-pandas-0.22.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v4r8428s77hy2rwbq9v58sfnf0zhigky-python2.7-pvlib-0.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/065d0n3gpqfzxnqabpcg3m8b1jhqcn80-python3.6-pvlib-0.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/065d0n3gpqfzxnqabpcg3m8b1jhqcn80-python3.6-pvlib-0.5.2.drv', '/nix/store/v4r8428s77hy2rwbq9v58sfnf0zhigky-python2.7-pvlib-0.5.2.drv' failed
```
