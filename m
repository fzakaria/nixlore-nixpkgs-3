From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: add version to haskellCompilerName
Date: Thu, 14 Jun 2018 15:39:15 +0000
Message-ID: <42023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42023
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for some cabal2nix stuff in getting the version.
Previously we had left out the version but apparently this can cause
problems in some scenarios. Hopefully this is the correct use of
haskellCompilerName.

/cc @elvishjerricco @peti @ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42023
base-commit: e921a05febccbafa463be3a95bf2ff98811010e1
