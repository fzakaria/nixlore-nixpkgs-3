From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.30.0 -> 0.31.0
Date: Tue, 20 Mar 2018 11:10:57 +0000
Message-ID: <37433.c374559687@nixpkgs.nixlore.dev>
In-Reply-To: <37433@nixpkgs.nixlore.dev>
References: <37433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37433#issuecomment-374559687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37433&attempt_id=01aa6ba7-bfde-4be1-9ec5-b02d4566945e)

Attempted: gparted

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0
shrinking /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/sbin/.gpartedbin-wrapped
gzipping man pages under /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/bin  /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/sbin
patching script interpreter paths in /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0
/nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/bin/.gparted-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-gparted-0.31.0.drv-0 in /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0...
moving /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/sbin/* to /nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0/bin
/nix/store/fvg6pam343ci69qdjrcw1yqjznmhnwq5-gparted-0.31.0
```
