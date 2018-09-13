From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.zodb: fix tests
Date: Thu, 13 Sep 2018 11:39:13 +0000
Message-ID: <46602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46602
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960 

Tests failed after `persistent` was updated to 4.4. Apply an upstream patch to fix them.
This should also fix `vulnix`.

###### Things done

- [x] built in a sandbox on NixOS x64_64-linux
- [x] passes nix-review

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46602
base-commit: da7990eb5a8d5e5c6ccdf922ef963c0752947ac9
