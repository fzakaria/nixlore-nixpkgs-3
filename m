From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 17:54:57 +0000
Message-ID: <43823.c406362044@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406362044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=ca587826-c697-4e16-aa1f-09abc9f9406e)

Attempted: pipenv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1/lib  /nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1/bin
patching script interpreter paths in /nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1
checking for references to /build in /nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1...
wrapping `/nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1/bin/pipenv-resolver'...
wrapping `/nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1/bin/pipenv'...
wrapping `/nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1/bin/pewtwo'...
/nix/store/kz0230gdxk3hn425f0zygcnnk3srpc0z-pipenv-2018.7.1
```
