From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.12.17 -> 18.14.9
Date: Sat, 10 Nov 2018 09:42:10 +0000
Message-ID: <50147.c437571582@nixpkgs.nixlore.dev>
In-Reply-To: <50147@nixpkgs.nixlore.dev>
References: <50147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50147#issuecomment-437571582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50147&attempt_id=6ba775dd-f8f9-43a1-8c9d-71a94474c41a)

Attempted: clickhouse

Partial log (click to expand)
```
shrinking /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/bin/clickhouse
shrinking /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/bin/config-processor
shrinking /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/bin/corrector_utf8
shrinking /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/bin/clickhouse-zookeeper-cli
shrinking /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/lib/libclickhouse.so.18.14.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/lib  /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9/bin
patching script interpreter paths in /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9
checking for references to /build in /nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9...
/nix/store/xpcip8ni7zrb0sdvac3hcjs3hsdrhlg1-clickhouse-18.14.9
```
