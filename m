From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nzbget: 16.4 -> 17.0-r1686 and nzbget service
Date: Fri, 13 May 2016 17:04:04 +0000
Message-ID: <15435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15435
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Using this code for >1 week on multiple hosts
- Built on platform(s)
  - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Using 17.0-r1686 testing release as current nzbget 16.4 in nixpkgs is broken. This resolves #15169.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15435
base-commit: 21efdd800358ded599f1d11acb0064ce9bff7f5d
