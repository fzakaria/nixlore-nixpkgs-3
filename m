From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/nexus: fix for i686
Date: Fri, 18 May 2018 21:32:23 +0000
Message-ID: <40743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40743
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#40257. Test failed on i686 because qemu-system-i386 can only simulate 2047M RAM (not 2048).

/cc @Ma27

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40743
base-commit: e3a7d55d3e6bf6243fafcd102ccb886bdb495a1b
