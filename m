From: "drets" <drets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update URL for broadcom-sta driver.
Date: Thu, 08 Dec 2016 10:02:16 +0000
Message-ID: <20998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20998
X-GitHub-Login: drets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix after “broadcom” driver movement.

###### Things done

- [x] Tested using `nix-build nixpkgs --check -A linuxPackages_4_8.broadcom_sta.src`
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20998
base-commit: 1c50bdd928cec055d2ca842e2cf567aba2584efc
