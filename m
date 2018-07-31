From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.0 -> 0.25.1; mint 0.1.0 -> 0.2.0
Date: Tue, 31 Jul 2018 10:31:06 +0000
Message-ID: <44237.c409174135@nixpkgs.nixlore.dev>
In-Reply-To: <44237@nixpkgs.nixlore.dev>
References: <44237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44237#issuecomment-409174135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44237&attempt_id=ef4adbbe-de33-4532-b599-53fcd3850e18)

Attempted: mint, shards, crystal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0
shrinking /nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0/bin/mint
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0/bin
patching script interpreter paths in /nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0
checking for references to /build in /nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0...
/nix/store/v2rqpv5vw19b6ad1v70xd8p0p4kcgixw-mint-0.2.0
/nix/store/lz50fwsrw7cv05yacfm5l6pp95xp603v-shards-0.8.1
/nix/store/2g4yl2ls0lrna8n3ndp9irpw9yzhm9a7-crystal-0.25.1
```
