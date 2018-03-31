From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 10.1.2 -> 11.9.0
Date: Sat, 31 Mar 2018 04:03:33 +0000
Message-ID: <38166.c377663972@nixpkgs.nixlore.dev>
In-Reply-To: <38166@nixpkgs.nixlore.dev>
References: <38166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38166#issuecomment-377663972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38166&attempt_id=4561fc37-1d43-41e8-862a-cf982976be53)

Attempted: pipenv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0/lib  /nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0/bin
patching script interpreter paths in /nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0
checking for references to /build in /nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0...
wrapping `/nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0/bin/pipenv-resolver'...
wrapping `/nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0/bin/pipenv'...
wrapping `/nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0/bin/pewtwo'...
/nix/store/jlgk1agjwz1q8fv4l2q0n7qhms1jm96c-pipenv-11.9.0
```
