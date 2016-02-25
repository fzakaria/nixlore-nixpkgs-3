From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] kde5.kdepim
Date: Thu, 25 Feb 2016 21:27:08 +0000
Message-ID: <13462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13462
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS .
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

All dependencies of kdepim build. It seems as if akonadi is missing AkonadiConfig cmake file causing build of kdepim to fail.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13462
base-commit: bb73e25cdc0dfdf2509d0c6f87b6549fa658c09a
