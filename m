From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Wmii and libixp updated to use hg
Date: Wed, 02 Sep 2015 15:37:34 +0000
Message-ID: <9609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9609
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately libixp (libixp_for_wmii) and wmii (wmiiSnap) had unintuitive attribute names, so I added the new wmii_hg and libixp_hg  and removed the old ones. Also, `wmiimenu` is now included as `wimenu` in the current `wmii_hg` package so I removed the ancient `wmiimenu` package.

Put the uncompatible changes into the release notes and rebuilt my system fine with these changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9609
base-commit: 44788bb2ce5ecb025b63c71226ab613a05a334d3
