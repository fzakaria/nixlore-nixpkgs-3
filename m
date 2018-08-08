From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 1.9.2 -> 1.9.3
Date: Wed, 08 Aug 2018 04:00:55 +0000
Message-ID: <44662.c411277244@nixpkgs.nixlore.dev>
In-Reply-To: <44662@nixpkgs.nixlore.dev>
References: <44662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44662#issuecomment-411277244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44662&attempt_id=50b93fe2-c137-4950-8b2d-8166d745b420)

Attempted: libytnef

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3
shrinking /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3/bin/ytnefprint
shrinking /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3/bin/ytnef
shrinking /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3/lib/libytnef.so.0.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3/lib  /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3/bin
patching script interpreter paths in /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3
checking for references to /build in /nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3...
/nix/store/v95xd65nhl33kkisw9yc0xnjkjyi872m-libytnef-1.9.3
```
