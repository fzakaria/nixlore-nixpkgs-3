From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/hardened: fix test
Date: Fri, 18 May 2018 22:25:38 +0000
Message-ID: <40745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40745
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#40257. Test failed because `pgrep -u` segfaults when accesss to proc info is denied on a hardened system.

###### Things done

- [x] Tested via NixOS test(s) on x86_64-linux and i686-linux
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40745
base-commit: bd078c1a313a0eadb8232f3732e9700cc52253b1
