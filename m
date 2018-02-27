From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 02:44:40 +0000
Message-ID: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool --version` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load --version` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump -h` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump --help` got 0 exit code
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump -V` and found version 1.14.1
- ran `/nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump --version` and found version 1.14.1
- found 1.14.1 with grep in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1
- found 1.14.1 in filename of file in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1

cc "@vrthra"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35705
base-commit: 81834af11c791099917c6017dc6ec0e8f3efbfa8
