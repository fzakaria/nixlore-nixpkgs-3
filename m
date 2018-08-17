From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.15 -> 2.5.16
Date: Fri, 17 Aug 2018 11:45:09 +0000
Message-ID: <45245.c413840231@nixpkgs.nixlore.dev>
In-Reply-To: <45245@nixpkgs.nixlore.dev>
References: <45245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45245#issuecomment-413840231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45245&attempt_id=4ae3206f-60fb-491a-82a6-03d75683ece7)

Attempted: dar

Partial log (click to expand)
```
shrinking /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/bin/dar_slave
shrinking /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/bin/dar_xform
shrinking /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/bin/dar
shrinking /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/lib/libdar.so.5000.12.3
gzipping man pages under /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/lib  /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16/bin
patching script interpreter paths in /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16
checking for references to /build in /nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16...
/nix/store/ci3vmhzpzdmb8gxf7vi32hl4yjk8lpkx-dar-2.5.16
```
