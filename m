From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol_light: 2017-07-06 -> 2018-09-30
Date: Fri, 05 Oct 2018 14:56:56 +0000
Message-ID: <47918.c427394532@nixpkgs.nixlore.dev>
In-Reply-To: <47918@nixpkgs.nixlore.dev>
References: <47918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47918#issuecomment-427394532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47918&attempt_id=bac4b8dd-d997-49d9-80d6-002b8bdb7f72)

Attempted: hol_light

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/lib  /nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/bin
patching script interpreter paths in /nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30
/nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/bin/hol_light: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/lib/hol_light/miz3/bin/miz3: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/lib/hol_light/holtest_parallel: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30/lib/hol_light/holtest: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30...
/nix/store/dgw1w3sk4fsqxpbwh2kicjr3jx5gl49b-hol_light-2018-09-30
```
