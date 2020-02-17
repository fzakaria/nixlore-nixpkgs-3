From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests: fix more loaOf deprecation warnings
Date: Mon, 17 Feb 2020 09:09:49 +0000
Message-ID: <80346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80346
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Issue #77189

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via nixosTests.glusterfs ✔, nixosTests.orangefs ✗, nixosTests.nfs{3,4} ✔
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The orangefs test is failing because the package doesn't build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80346
base-commit: cfc21ad059c2bd850deee0d75350144c2cd4d4b8
