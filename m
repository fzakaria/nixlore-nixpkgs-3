From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hol: Fixed build
Date: Sun, 10 Sep 2017 09:47:22 +0000
Message-ID: <29186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29186
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`hol` has very strict dependencies, and fails during the haddock phase because of some syntax error. A jailbreak and a patch from a PR fix those issues.

###### Things done
Built with `nix-build -A haskellPackages.hol`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29186
base-commit: 5dcf5d6d050ae1f155573631aa0305f34284118b
