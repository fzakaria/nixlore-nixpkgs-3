From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] picat: 1.9-4 -> 2.3
Date: Fri, 09 Mar 2018 16:16:14 +0000
Message-ID: <36662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36662
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin/picat -h` got 0 exit code
- ran `/nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3/bin/picat --help` got 0 exit code
- found 2.3 with grep in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3
- found 2.3 in filename of file in /nix/store/h0h3a0dk1zarzilxh7v60wz3xfkrz8gh-picat-2.3

cc @earldouglas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36662
base-commit: 342743c90396bdc91ec6b88e2aa80e9eb7bc0118
