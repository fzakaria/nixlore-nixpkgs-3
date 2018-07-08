From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 15:02:03 +0000
Message-ID: <43219.c403293766@nixpkgs.nixlore.dev>
In-Reply-To: <43219@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#issuecomment-403293766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43219&attempt_id=0894c637-b9fa-4e17-9b39-13706958c4c5)

Attempted: python2.pkgs.authres, python3.pkgs.authres

Partial log (click to expand)
```
/build/authres-1.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/914mkrhnmsyl4jymsr6aznfvbinmwlbf-python3.6-authres-1.1.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/914mkrhnmsyl4jymsr6aznfvbinmwlbf-python3.6-authres-1.1.0/lib
patching script interpreter paths in /nix/store/914mkrhnmsyl4jymsr6aznfvbinmwlbf-python3.6-authres-1.1.0
checking for references to /build in /nix/store/914mkrhnmsyl4jymsr6aznfvbinmwlbf-python3.6-authres-1.1.0...
running install tests
/nix/store/prm3haaazarl0im0gs10ldsq0ydpka2a-python2.7-authres-1.1.0
/nix/store/914mkrhnmsyl4jymsr6aznfvbinmwlbf-python3.6-authres-1.1.0
```
