From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 03:18:44 +0000
Message-ID: <41162.c392408670@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392408670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=287117e3-ba65-4503-be34-39b04d12cec0)

Attempted: coyim, salut_a_toi, weechat, gwyddion, ripser

The following builds were skipped because they don't evaluate on x86_64-linux: uzbl

Partial log (click to expand)
```
running post installation stuff
symbolically linking /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1/lib/python2.7/site-packages/sat/sat.sh -> /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1/bin/sat
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1/lib  /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1/bin
patching script interpreter paths in /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1
/nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1/lib/python2.7/site-packages/sat/sat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r1s6v5cikmnv2wplj1npijs45wzq7mp2-salut-a-toi-0.6.1...
```
