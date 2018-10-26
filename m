From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.10.9 -> 2018.10.13
Date: Fri, 26 Oct 2018 21:39:34 +0000
Message-ID: <49196.c433550756@nixpkgs.nixlore.dev>
In-Reply-To: <49196@nixpkgs.nixlore.dev>
References: <49196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49196#issuecomment-433550756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49196&attempt_id=726a4382-8c35-4e4b-b43a-92de2b23fb99)

Attempted: pipenv

Partial log (click to expand)
```
Successfully installed pipenv-2018.10.13
/build/pipenv-2018.10.13
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13/lib  /nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13/bin
patching script interpreter paths in /nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13
checking for references to /build in /nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13...
wrapping `/nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13/bin/pipenv-resolver'...
wrapping `/nix/store/b33irbnvnd69wwcps01iar4aanwhl5gx-pipenv-2018.10.13/bin/pipenv'...
```
