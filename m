From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add noHaddock flag to modular-artihmetic
Date: Mon, 26 Aug 2013 15:21:04 +0000
Message-ID: <866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/866
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building of haddock for packages with UTF-8 source is already
fixed in the stdenv-updates branch.  This fixes modular-arithmetic
until that branch is merged.  Will send another pull request to
add back haddock for that branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/866
base-commit: 7ee76ebd0c59422df32d1e6836de1f5cc0f71911
