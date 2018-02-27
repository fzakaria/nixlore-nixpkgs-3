From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 02:36:19 +0000
Message-ID: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctl --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigctld --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigmem --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigsmtr --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rigswr --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctl --version` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld -h` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld --help` got 0 exit code
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld -V` and found version 3.1
- ran `/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin/rotctld --version` and found version 3.1
- found 3.1 with grep in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1
- found 3.1 in filename of file in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1

cc "@relrod"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35697
base-commit: e0c82dcdfcbcd86d2d1420702dca225861576405
