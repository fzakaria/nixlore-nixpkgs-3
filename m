From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Thu, 23 Aug 2018 20:55:42 +0000
Message-ID: <45366.c415568136@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415568136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45366&attempt_id=6b97428a-960f-48b1-ad58-5a5cfde48058)

Attempted: subberthehut

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20
shrinking /nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20/bin/subberthehut
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20/bin
patching script interpreter paths in /nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20
checking for references to /build in /nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20...
/nix/store/yhd6ps35xgfdixqn59s0m6ppdm2a0lsg-subberthehut-20
```
