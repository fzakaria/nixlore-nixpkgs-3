From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.6.1 -> 2.10.9
Date: Mon, 03 Sep 2018 21:23:54 +0000
Message-ID: <45995.c418194617@nixpkgs.nixlore.dev>
In-Reply-To: <45995@nixpkgs.nixlore.dev>
References: <45995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45995#issuecomment-418194617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45995&attempt_id=e580c1ad-52ad-4d76-8847-1ac0d5fdd0db)

Attempted: gede

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9
shrinking /nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9/bin/.gede-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9/bin
patching script interpreter paths in /nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9
checking for references to /build in /nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9...
postPatchMkspecs
/nix/store/rdvhvpjijwf5cqc9w9rl9902wha2zip9-gede-2.10.9
```
