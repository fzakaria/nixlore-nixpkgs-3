From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] e2fsprogs: 1.43.8 -> 1.43.9
Date: Mon, 26 Feb 2018 04:37:14 +0000
Message-ID: <35624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35624
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/lsattr -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/lsattr -v` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/debugfs -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/dumpe2fs -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e2fsck -V` and found version 1.43.9
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt -h` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt --help` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/e4crypt help` got 0 exit code
- ran `/nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin/bin/mke2fs -V` and found version 1.43.9
- found 1.43.9 with grep in /nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin
- found 1.43.9 in filename of file in /nix/store/fl7n7l6qww82jx6ldqb5j01s2gii5civ-e2fsprogs-1.43.9-bin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35624
base-commit: 6d1ee453027da82c0380f0c64225bbe5fc9b3fad
