From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] splix: cleanup
Date: Sat, 27 Feb 2016 17:38:51 +0000
Message-ID: <13509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13509
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS amd64
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes comments made by @jagajaga in #12532. /cc @bendlas as well.
- remove commented code
- remove unused patch
- fix package naming

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13509
base-commit: 0fc6de6c3a9e889642807e9aff36f076126805bc
