From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Mon, 23 Jul 2018 03:49:50 +0000
Message-ID: <43972.c406931458@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406931458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=b8b6f89c-3df8-482a-9b27-4c9444de4600)

Attempted: pipenv, python

Partial log (click to expand)
```
/build/requests-2.19.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pypz6q2bjjzvkc4v7yxhmp02zsl253k4-python3.6-requests-2.19.1
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pypz6q2bjjzvkc4v7yxhmp02zsl253k4-python3.6-requests-2.19.1/lib
patching script interpreter paths in /nix/store/pypz6q2bjjzvkc4v7yxhmp02zsl253k4-python3.6-requests-2.19.1
checking for references to /build in /nix/store/pypz6q2bjjzvkc4v7yxhmp02zsl253k4-python3.6-requests-2.19.1...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
cannot build derivation '/nix/store/r1znq8kw8r2awcjld60638xzqry3dh1v-pipenv-2018.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r1znq8kw8r2awcjld60638xzqry3dh1v-pipenv-2018.7.1.drv' failed
```
