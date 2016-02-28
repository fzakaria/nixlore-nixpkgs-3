From: "mdekstrand" <mdekstrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nano: build info manual
Date: Sun, 28 Feb 2016 02:10:15 +0000
Message-ID: <13527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13527
X-GitHub-Login: mdekstrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [ ] Built on platform(s): .
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This patch enables `texinfo` as a `nano` dependency to include the info manual in the Nano packages.

I did this because the info manual is more complete than the man page, and I was tired of `info nano` not working.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13527
base-commit: 2d05e4d5a4f2edbbe3ba6dcf1dbe5004a008f9f5
