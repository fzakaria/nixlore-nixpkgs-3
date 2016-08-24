From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: revert default back to go_1_6
Date: Wed, 24 Aug 2016 17:36:41 +0000
Message-ID: <17967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17967
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The new go package `go_1_7` does not work on darwin, this just reverts the default back to a version that works on all platforms.
###### Things done
- Built on platform(s)
  - [x] ~~No Changes~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17967
base-commit: e208e698f9a44b610334d30d7b19c3480f81edbe
