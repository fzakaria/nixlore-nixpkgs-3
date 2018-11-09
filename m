From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: 1.1.5 -> 1.1.6
Date: Fri, 09 Nov 2018 18:22:24 +0000
Message-ID: <50046.c437449388@nixpkgs.nixlore.dev>
In-Reply-To: <50046@nixpkgs.nixlore.dev>
References: <50046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50046#issuecomment-437449388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50046&attempt_id=e59cc4f3-ae10-45de-8a2e-c30cb32554b8)

Attempted: multimon-ng

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6
shrinking /nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6/bin/multimon-ng
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6/bin
patching script interpreter paths in /nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6
checking for references to /build in /nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6...
/nix/store/g5z9y7bkwcg9zc6y4kcqf49j3aki4c0w-multimon-ng-1.1.6
```
