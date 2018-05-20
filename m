From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dnscrypt-proxy: fix apparmor profile and test
Date: Sun, 20 May 2018 00:30:56 +0000
Message-ID: <40801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40801
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#40257. `dnscrypt-proxy` test failed because the module's  apparmor profile was incomplete.
- fix apparmor profile
- improve test timing, prevent non-deterministic failure

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40801
base-commit: f4ec18aaaca9e46b4f304d2a7f5f06bd6222c0e5
