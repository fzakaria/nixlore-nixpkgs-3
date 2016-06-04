From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell.lib.buildStackProject: allow passing in a custom GHC version.
Date: Sat, 04 Jun 2016 22:33:39 +0000
Message-ID: <15989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15989
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the user could only compile using the default version of GHC
in Nixpkgs. Now this can be changed by setting the `ghc` attribute
appropriately.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15989
base-commit: f663822cc8a810c767203bd3bd4199b3efb7e2bb
