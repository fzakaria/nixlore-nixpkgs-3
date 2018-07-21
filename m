From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Sat, 21 Jul 2018 13:11:46 +0000
Message-ID: <43823.c406795883@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406795883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=c71b52c0-fb49-4f19-b113-0b8465e9725c)

Attempted: pipenv

Partial log (click to expand)
```
/build/pipenv-2018.7.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1/lib  /nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1/bin
patching script interpreter paths in /nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1
checking for references to /build in /nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1...
wrapping `/nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1/bin/pewtwo'...
wrapping `/nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1/bin/pipenv-resolver'...
wrapping `/nix/store/syh9w99f8f3dylq22i0b5g1pi03ks8kd-pipenv-2018.7.1/bin/pipenv'...
```
