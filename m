From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: 2017-12-27 -> 0.4.1
Date: Mon, 08 Oct 2018 21:25:29 +0000
Message-ID: <48077.c427984222@nixpkgs.nixlore.dev>
In-Reply-To: <48077@nixpkgs.nixlore.dev>
References: <48077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48077#issuecomment-427984222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48077&attempt_id=d161b180-0b86-4e42-b93c-0806ac14f1cc)

Attempted: bitlbee-discord

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1
shrinking /nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1/lib/bitlbee/discord.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1/lib
patching script interpreter paths in /nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1
checking for references to /build in /nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1...
/nix/store/i8hgibqkck529gwkni6z0z3km99cz6s8-bitlbee-discord-0.4.1
```
