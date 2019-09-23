From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] networkd: disallow useDHCP
Date: Mon, 23 Sep 2019 14:53:35 +0000
Message-ID: <69302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is preparation to switch to networkd by default in 20.03
Also intended for 19.09, does not change anything in the default config.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz @flokli @arianvp @disassembler @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69302
base-commit: fb6595eafdb90ef0bc7a31c2bfc9204e4cad11d9
