From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: 1.1.4 -> 1.1.5
Date: Fri, 20 Apr 2018 10:02:43 +0000
Message-ID: <39215.c383049330@nixpkgs.nixlore.dev>
In-Reply-To: <39215@nixpkgs.nixlore.dev>
References: <39215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39215#issuecomment-383049330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39215&attempt_id=deaf722d-a984-42b8-826d-38c33ffad2f3)

Attempted: multimon-ng

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5
shrinking /nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5/bin/multimon-ng
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5/bin
patching script interpreter paths in /nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5
checking for references to /build in /nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5...
/nix/store/x6nij8yvdp14h930scg09x7dbbxn6srf-multimon-ng-1.1.5
```
