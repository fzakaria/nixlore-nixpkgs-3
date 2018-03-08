From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Thu, 08 Mar 2018 04:16:22 +0000
Message-ID: <36485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36485
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle -h` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle --help` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle help` got 0 exit code
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle -v` and found version 1.16.1
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle --version` and found version 1.16.1
- ran `/nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1/bin/bundle version` and found version 1.16.1
- found 1.16.1 with grep in /nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1
- found 1.16.1 in filename of file in /nix/store/fbbvzgri8gmzq1s5q68f6xh87771rhf4-bundler-1.16.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36485
base-commit: 05412c95da24b1f6eada4f260eca0bd6dc83c8c2
