From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fwupd: 1.2.8 -> 1.2.10"
Date: Tue, 20 Aug 2019 00:59:01 +0000
Message-ID: <67000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67000
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#66886

Tests were failing like
```
Getting the list of remotes...
PolicyKit files are missing, see https://github.com/hughsie/fwupd/wiki/PolicyKit-files-are-missing
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)
(9.95 seconds)
error: command `gnome-desktop-testing-runner' did not succeed (exit code 2)
(9.95 seconds)
command `gnome-desktop-testing-runner' did not succeed (exit code 2)
cleaning up
```

and this needs to manually updated pretty much always.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67000
base-commit: 21d599839c482fe421dc7136f5a16e8cde7d4c2c
