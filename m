From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Drop obsolete "haskell-ng" and "haskellngPackages" aliases.
Date: Tue, 10 Nov 2015 14:38:38 +0000
Message-ID: <10939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10939
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell NG became the default implementation in Nixpkgs over half a year ago in commit c0c82ea2ebbcf0632260a931cf832cac1c8a014e. This means the "ng" names are obsolete and should no longer be used. They'll continue to function in the release-15.09 branch for the sake of backwards compatibility, but the master branch no longer supports them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10939
base-commit: d4c27381dc3fff79a4c7aa54b35d4df7169b71bd
