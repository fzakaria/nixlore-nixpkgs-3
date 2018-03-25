From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.6 -> 0.9.6.7, fix packaging
Date: Sun, 25 Mar 2018 11:57:43 +0000
Message-ID: <37742.c375964881@nixpkgs.nixlore.dev>
In-Reply-To: <37742@nixpkgs.nixlore.dev>
References: <37742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37742#issuecomment-375964881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37742&attempt_id=4c5ea260-b07b-423d-a409-21af12a79786)

Attempted: translate-shell

Partial log (click to expand)
```
[OK] translate-shell installed.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7
gzipping man pages under /nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7/bin
patching script interpreter paths in /nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7
/nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7/bin/.trans-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7...
/nix/store/l7j6va2kflrqcbymhb2dddad3dvg0d3j-translate-shell-0.9.6.7
```
