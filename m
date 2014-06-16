From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Agda: upgrade to 2.4.0
Date: Mon, 16 Jun 2014 21:04:13 +0000
Message-ID: <2981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2981
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not test this on master as I keep al my boxes on 14.04. I did eyeball the haskell changes on master and adjusted my commits accordingly, so I think it should be fine.

Cabal2nix's postInstall hook will receive its own pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2981
base-commit: 61e8fe50c21cd96f5dac5d6884f90c5e147047bc
