From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Yosys updates
Date: Wed, 17 Oct 2018 06:58:11 +0000
Message-ID: <48605.c430512182@nixpkgs.nixlore.dev>
In-Reply-To: <48605@nixpkgs.nixlore.dev>
References: <48605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48605#issuecomment-430512182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48605&attempt_id=b5415543-0577-409b-b6c7-fd05373dd053)

Attempted: symbiyosys, nextpnr

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12/bin/sby
/nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12/bin/sby: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/bin/python3"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12/bin
patching script interpreter paths in /nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12
checking for references to /build in /nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12...
/nix/store/b7bhydva9l7jaj1xq4d6wi11j8avgcb6-symbiyosys-2018.09.12
/nix/store/2rmdks5z7rvgih71hxxmxbarm3z6ak79-nextpnr-2018.10.17
```
