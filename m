From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: 2017-12-27 -> 0.4.1
Date: Mon, 08 Oct 2018 21:24:33 +0000
Message-ID: <48077.c427983985@nixpkgs.nixlore.dev>
In-Reply-To: <48077@nixpkgs.nixlore.dev>
References: <48077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48077#issuecomment-427983985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48077&attempt_id=e0955f03-f464-4949-b3da-965448c3e3e0)

Attempted: bitlbee-discord

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1
shrinking /nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1/lib/bitlbee/discord.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1/lib
patching script interpreter paths in /nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1
checking for references to /build in /nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1...
/nix/store/3zgj0fkx9c7fxpb42r83zg4rp88vn66a-bitlbee-discord-0.4.1
```
