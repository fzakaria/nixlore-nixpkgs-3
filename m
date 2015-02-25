From: "aavogt" <aavogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] let generate-cran-packages.R complete without needing to download the whole CRAN
Date: Wed, 25 Feb 2015 23:00:42 +0000
Message-ID: <6566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6566
X-GitHub-Login: aavogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CRAN doesn't include old versions at the urls that nix is looking at. So nixpkgs cran packages break pretty quickly. `generate-cran-packages.R` completes much quicker with this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6566
base-commit: 4ef3c64d2ed6bb9637350942a1d372091f13c64f
