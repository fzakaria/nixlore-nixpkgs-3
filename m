From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix meld package that broke the hicolor icon theme.
Date: Wed, 01 Jul 2015 04:19:10 +0000
Message-ID: <8580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8580
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breakage was cause by the package outputing its own
version of index.cache to `share/icons/hicolor`.

Used the `hicolor_icon_theme` hook to perform automated cleanup.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8580
base-commit: 013f88ac7e4c679868bfac5c6d9b896c9b13fd99
