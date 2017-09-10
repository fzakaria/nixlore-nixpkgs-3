From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: introduce failOnAllWarnings
Date: Sun, 10 Sep 2017 11:13:51 +0000
Message-ID: <29194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29194
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti applying `haskell.lib.failOnAllWarnings` to a Haskell package enables the `-Wall` and `-Werror` GHC options to turn all warnings into build failures.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29194
base-commit: ad4f798c0b87d40b43c2297397ba988c504ee5eb
