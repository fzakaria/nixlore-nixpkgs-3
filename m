From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Improved makeOverridable
Date: Wed, 12 Jul 2017 02:34:48 +0000
Message-ID: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for this change: As explained in #26561, using `haskellPackages.extend` breaks `haskellPackages.override`, meaning there is no way to override the arguments passed to `haskellPackages`, such as `all-cabal-hashes`. This PR introduces a much more powerful notion of overriding into `makeOverridable` so that the solution to this problem can be enjoyed by everything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27319
base-commit: 734788b71da12826520e1e4322323b955bdf2eee
