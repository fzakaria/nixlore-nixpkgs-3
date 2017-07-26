From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jailbreak-cabal: specifically use ghc802 override in ghc821 config
Date: Wed, 26 Jul 2017 17:48:04 +0000
Message-ID: <27665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27665
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Otherwise this will infinite loop when:
    
    pkgs.haskellPackages = pkgs.haskell.packages.ghc821

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27665
base-commit: 44a18ddd317e47d7330b56077fef8be3f4a66c80
