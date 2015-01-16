From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add haskellngPackages.cabal2nix missing dependencies
Date: Fri, 16 Jan 2015 05:06:49 +0000
Message-ID: <5800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5800
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added QuickCheck, deepseq-generics and hspec to buildDepends. I didn't automatically merge this because I'm unsure of the current guidelines for packaging in haskellngPackages. Should I have manually edited this expression to get it to compile? Should I instead check out the git source of cabal2nix and put a fix in there?

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5800
base-commit: 06f722654108003be5b689921178bfe67047e7cb
