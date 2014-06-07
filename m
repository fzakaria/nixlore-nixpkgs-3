From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yi: improve expression
Date: Sat, 07 Jun 2014 19:34:50 +0000
Message-ID: <2863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2863
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable Haddock docs so that it actually builds (bug in GHC 7.6.3), make
pango optional (OSX people often complain), tell the binary where to
find various libraries needed at runtime (currently it could not find
even its own library).

This should allow Yi to build on Hydra again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2863
base-commit: 393923a8697e7ce7da0cd434a1025102fb9aa47c
