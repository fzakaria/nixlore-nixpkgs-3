From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.10.13 -> 2018.11.14
Date: Mon, 19 Nov 2018 00:50:25 +0000
Message-ID: <50651.c439742042@nixpkgs.nixlore.dev>
In-Reply-To: <50651@nixpkgs.nixlore.dev>
References: <50651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50651#issuecomment-439742042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50651&attempt_id=9ad0f1a4-c287-42c2-ac29-e11b8ae0b919)

Attempted: pipenv

Partial log (click to expand)
```
/build/pipenv-2018.11.14
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14/lib  /nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14/bin
patching script interpreter paths in /nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14
checking for references to /build in /nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14...
wrapping `/nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14/bin/pipenv-resolver'...
wrapping `/nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14/bin/pipenv'...
/nix/store/8s6p11n53lhz183nv4lra7xihpq0nz3k-pipenv-2018.11.14
```
