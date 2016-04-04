From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mosh: fix segfaulting issue
Date: Mon, 04 Apr 2016 13:26:41 +0000
Message-ID: <14441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14441
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes mosh-server segfaulting. Background on the issue causing this can be found at https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=817929
###### Things done:
- Built on platform(s)
  - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @viric 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14441
base-commit: 0d39f485f07f0e8583b7183583442021f65dfc32
