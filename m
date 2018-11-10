From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sat, 10 Nov 2018 00:54:39 +0000
Message-ID: <50096.c437541364@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-437541364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=aa103b23-04ec-47d8-984e-69d4a7330a64)

Attempted: heroku

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2/bin
patching script interpreter paths in /nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2
/nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2/share/heroku/node_modules/heroku-cli-util/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2/share/heroku/node_modules/opn/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2/share/heroku/node_modules/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2/share/heroku/bin/heroku: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2...
/nix/store/5vscgczrpc98myh5i5vwxvnyxiya5vpq-heroku-7.18.2
```
