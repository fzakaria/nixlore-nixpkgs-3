From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acoustid-fingerprinter: use https to fetch package
Date: Sun, 13 Aug 2017 11:45:33 +0000
Message-ID: <28231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28231
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Use HTTPS to retreive package.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @ehmry 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28231
base-commit: 48541d463bb8180de10d705da7ac0d0f5c1d632d
