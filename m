From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.4 -> 1.5.5
Date: Wed, 28 Mar 2018 17:02:17 +0000
Message-ID: <38009.c376960822@nixpkgs.nixlore.dev>
In-Reply-To: <38009@nixpkgs.nixlore.dev>
References: <38009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38009#issuecomment-376960822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38009&attempt_id=66d8ab90-103a-419f-a195-138572cbb91b)

Attempted: babeltrace

Partial log (click to expand)
```
shrinking /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib/libbabeltrace-ctf-metadata.so.1.0.0
shrinking /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib/libbabeltrace-ctf-text.so.1.0.0
shrinking /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib/libbabeltrace-dummy.so.1.0.0
shrinking /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib/libbabeltrace.so.1.0.0
shrinking /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib/libbabeltrace-lttng-live.so.1.0.0
gzipping man pages under /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/lib  /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5/bin
patching script interpreter paths in /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5
checking for references to /tmp/nix-build-babeltrace-1.5.5.drv-0 in /nix/store/yhd43sy0rj5fr0gwh298l959b7bmcsh8-babeltrace-1.5.5...
```
