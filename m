From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.10.9 -> 2018.10.13
Date: Fri, 26 Oct 2018 21:40:05 +0000
Message-ID: <49196.c433550854@nixpkgs.nixlore.dev>
In-Reply-To: <49196@nixpkgs.nixlore.dev>
References: <49196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49196#issuecomment-433550854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49196&attempt_id=170a5d49-83be-450a-be3d-e497364b876a)

Attempted: pipenv

Partial log (click to expand)
```
Successfully installed pipenv-2018.10.13
/build/pipenv-2018.10.13
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13/lib  /nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13/bin
patching script interpreter paths in /nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13
checking for references to /build in /nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13...
wrapping `/nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13/bin/pipenv-resolver'...
wrapping `/nix/store/p9nd3jv9jrwnwfdznjmxq8znxzcg9f12-pipenv-2018.10.13/bin/pipenv'...
```
