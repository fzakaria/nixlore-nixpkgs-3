From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.7.1 -> 2018.10.9
Date: Sun, 14 Oct 2018 04:55:50 +0000
Message-ID: <48376.c429596712@nixpkgs.nixlore.dev>
In-Reply-To: <48376@nixpkgs.nixlore.dev>
References: <48376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48376#issuecomment-429596712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48376&attempt_id=b5dcdfd0-1195-47cc-97ec-86723717778e)

Attempted: pipenv

Partial log (click to expand)
```
/build/pipenv-2018.10.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9/lib  /nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9/bin
patching script interpreter paths in /nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9
checking for references to /build in /nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9...
wrapping `/nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9/bin/pipenv-resolver'...
wrapping `/nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9/bin/pipenv'...
/nix/store/hkjn8wc2fbmc7ihh5jkbg45ppx4kjgp4-pipenv-2018.10.9
```
