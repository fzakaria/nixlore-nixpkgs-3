From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowfox-updater: init at 1.5.2
Date: Wed, 27 Jun 2018 21:54:25 +0000
Message-ID: <42313.c400841436@nixpkgs.nixlore.dev>
In-Reply-To: <42313@nixpkgs.nixlore.dev>
References: <42313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42313#issuecomment-400841436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42313&attempt_id=bb03d5ad-4184-46d9-b6a1-f1b0b8f65219)

Attempted: shadowfox

Partial log (click to expand)
```
shrinking /nix/store/r042m0n1a2bmwm79zgd652wkxsnji99a-shadowfox-1.5.2-bin/bin/shadowfox-updater
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r042m0n1a2bmwm79zgd652wkxsnji99a-shadowfox-1.5.2-bin/bin
patching script interpreter paths in /nix/store/r042m0n1a2bmwm79zgd652wkxsnji99a-shadowfox-1.5.2-bin
checking for references to /build in /nix/store/r042m0n1a2bmwm79zgd652wkxsnji99a-shadowfox-1.5.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/d55zszy3lqw2zixj9ivwcac7p6hr74mm-shadowfox-1.5.2
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d55zszy3lqw2zixj9ivwcac7p6hr74mm-shadowfox-1.5.2
checking for references to /build in /nix/store/d55zszy3lqw2zixj9ivwcac7p6hr74mm-shadowfox-1.5.2...
/nix/store/r042m0n1a2bmwm79zgd652wkxsnji99a-shadowfox-1.5.2-bin
```
