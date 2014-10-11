From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sat, 11 Oct 2014 18:02:12 +0000
Message-ID: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR generalizes the Haskell infrastructure in Nix from GHC to any haskellCompiler. It does not trigger any actual changes to the packages or derivations in Nix. It only provides hooks that different compiler can fill with their specific functions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4476
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
