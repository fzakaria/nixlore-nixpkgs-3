From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bump version 0.29.0 -> 0.30.0
Date: Fri, 12 Oct 2018 08:35:20 +0000
Message-ID: <48256.c429249322@nixpkgs.nixlore.dev>
In-Reply-To: <48256@nixpkgs.nixlore.dev>
References: <48256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48256#issuecomment-429249322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48256&attempt_id=c579a6c4-2bdc-4018-8619-c51b8315cfd9)

Attempted: minikube

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a7nfl59l0r625al6b2bgnv29nchdxvc8-minikube-0.30.0-bin
shrinking /nix/store/a7nfl59l0r625al6b2bgnv29nchdxvc8-minikube-0.30.0-bin/bin/minikube
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7nfl59l0r625al6b2bgnv29nchdxvc8-minikube-0.30.0-bin/bin
patching script interpreter paths in /nix/store/a7nfl59l0r625al6b2bgnv29nchdxvc8-minikube-0.30.0-bin
checking for references to /build in /nix/store/a7nfl59l0r625al6b2bgnv29nchdxvc8-minikube-0.30.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
```
