From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: make disableLargeAddressSpace configurable
Date: Fri, 29 Mar 2019 16:08:55 +0000
Message-ID: <58547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58547
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Even on Linux/NixOS, it can be useful to have a compiler without the large address space as it creates issues in some contexts (e.g., http://haskell.1045720.n5.nabble.com/Issues-with-the-large-address-space-allocator-and-HPC-systems-with-resource-limits-td5878939.html)

So, this PR makes the setting configurable.

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58547
base-commit: d3bb814ddd04328405cc75c031d47085c9ca2379
