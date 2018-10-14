From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.7.1 -> 2018.10.9
Date: Sun, 14 Oct 2018 04:55:39 +0000
Message-ID: <48376.c429596702@nixpkgs.nixlore.dev>
In-Reply-To: <48376@nixpkgs.nixlore.dev>
References: <48376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48376#issuecomment-429596702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48376&attempt_id=d4e4b823-ba87-438a-b0b1-513d7e2d0e8b)

Attempted: pipenv

Partial log (click to expand)
```
Successfully installed pipenv-2018.10.9
/build/pipenv-2018.10.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9/lib  /nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9/bin
patching script interpreter paths in /nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9
checking for references to /build in /nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9...
wrapping `/nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9/bin/pipenv-resolver'...
wrapping `/nix/store/krj439y8pjwvcrqlan29mbh2ld8vqmjh-pipenv-2018.10.9/bin/pipenv'...
```
