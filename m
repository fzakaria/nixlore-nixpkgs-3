From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.3.0 -> 1.3.10
Date: Mon, 19 Nov 2018 13:40:53 +0000
Message-ID: <50722.c439896008@nixpkgs.nixlore.dev>
In-Reply-To: <50722@nixpkgs.nixlore.dev>
References: <50722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50722#issuecomment-439896008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50722&attempt_id=e3f55c73-7908-4b14-a4ac-6d22a04263cd)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/lib  /nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin
patching script interpreter paths in /nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10...
/nix/store/w0gn7i361qk4bdw08la24kqilnw8gaz2-kotlin-1.3.10
```
