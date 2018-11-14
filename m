From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.11.3 -> 0.11.4
Date: Wed, 14 Nov 2018 00:37:47 +0000
Message-ID: <50336.c438493207@nixpkgs.nixlore.dev>
In-Reply-To: <50336@nixpkgs.nixlore.dev>
References: <50336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50336#issuecomment-438493207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50336&attempt_id=b3d3840e-e7b5-4195-97ed-d428d754d827)

Attempted: refind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4/bin
patching script interpreter paths in /nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4
/nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4/bin/refind-install: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4/bin/refind-mkfont: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4/bin/refind-mkrlconf: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4/bin/refind-mvrefind: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4...
/nix/store/f0dwvxg240nbb6q2fwccf0sm06wld100-refind-0.11.4
```
