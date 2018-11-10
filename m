From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.11 -> 3.12
Date: Sat, 10 Nov 2018 13:57:01 +0000
Message-ID: <50122.c437585628@nixpkgs.nixlore.dev>
In-Reply-To: <50122@nixpkgs.nixlore.dev>
References: <50122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50122#issuecomment-437585628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50122&attempt_id=7e53170a-d3e8-4fd3-bc69-11dd4d90cd6c)

Attempted: xfstests

Partial log (click to expand)
```
shrinking /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/lib/xfstests/ltp/doio
shrinking /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/lib/xfstests/ltp/aio-stress
shrinking /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/lib/xfstests/ltp/fsstress
shrinking /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/lib/xfstests/ltp/fsx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/lib  /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/bin
patching script interpreter paths in /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11
/nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11/bin/xfstests-check: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11...
/nix/store/43pa57c93qf7nbn7cfikab086adhl08v-xfstests-2018-04-11
```
