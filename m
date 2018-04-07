From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Sat, 07 Apr 2018 17:40:22 +0000
Message-ID: <38561.c379486625@nixpkgs.nixlore.dev>
In-Reply-To: <38561@nixpkgs.nixlore.dev>
References: <38561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38561#issuecomment-379486625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38561&attempt_id=32728ee9-06e9-4c11-9e73-0b3c93e6fff5)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/bin/defncopy
shrinking /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/lib/libsybdb.so.5.1.0
shrinking /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/lib/libct.so.4.0.0
gzipping man pages under /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/lib  /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/bin
patching script interpreter paths in /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80
/nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-freetds-1.00.80.drv-0 in /nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80...
/nix/store/wznadivgkf087g4rn7hnaxs9d7p3ni6v-freetds-1.00.80
```
