From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: 1.0.5 -> 1.0.6
Date: Mon, 19 Mar 2018 00:04:40 +0000
Message-ID: <37338.c374069026@nixpkgs.nixlore.dev>
In-Reply-To: <37338@nixpkgs.nixlore.dev>
References: <37338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37338#issuecomment-374069026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37338&attempt_id=43b9e259-ad6d-40c4-9908-d71c7b04287d)

Attempted: spaceFM

Partial log (click to expand)
```
shrinking /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin/spacefm
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin
patching script interpreter paths in /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6
/nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin/spacefm-installer: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6...
Wrapping program /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin/spacefm-installer
Wrapping program /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin/spacefm
Wrapping program /nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6/bin/spacefm-auth
/nix/store/npyri4j4sp1lc659kp60nb6pgqqsxrk2-spacefm-1.0.6
```
