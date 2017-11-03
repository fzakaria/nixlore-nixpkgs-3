From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "redmine: mark as broken"
Date: Fri, 03 Nov 2017 22:27:08 +0000
Message-ID: <31211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31211
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f9c9c1dac85444be95e970bced3d7dbbf7c7086d.

###### Motivation for this change

The Issue why this was marked as broken was already closed and I was able to build the package.

###### Things done

- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (debian with nix installed)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31211
base-commit: a5847e83783dc86be0e8fbc425155f0f129b3be0
