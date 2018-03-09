From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Fri, 09 Mar 2018 20:24:13 +0000
Message-ID: <36691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36691
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity -h` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity --help` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity help` got 0 exit code
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity -v` and found version 2.4.2
- ran `/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/bin/singularity --version` and found version 2.4.2
- found 2.4.2 with grep in /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2
- found 2.4.2 in filename of file in /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2

cc @jbedo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36691
base-commit: 922d55aae8c1a59b2ea2e31c7cbbbf4a92faa818
