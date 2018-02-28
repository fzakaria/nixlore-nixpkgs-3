From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sawfish: 1.12.0 -> 1.12.90
Date: Wed, 28 Feb 2018 03:48:46 +0000
Message-ID: <36011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36011
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --help` got 0 exit code
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --version` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/sawfish --help` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --help` got 0 exit code
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --version` and found version 1.12.90
- ran `/nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90/bin/.sawfish-wrapped --help` and found version 1.12.90
- found 1.12.90 with grep in /nix/store/yhvv6999gbqbjv952yk54g41flzsa8ca-sawfish-1.12.90

cc "@AndersonTorres"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36011
base-commit: a9a786943af1ef4c3451985a9364409b0cf77c74
