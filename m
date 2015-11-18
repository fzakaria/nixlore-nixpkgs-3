From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gsl: 1.16 -> 2.1
Date: Wed, 18 Nov 2015 08:03:28 +0000
Message-ID: <11113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11113
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes :
— gsl-2.0: https://savannah.gnu.org/forum/forum.php?forum_id=8392
— gsl-2.1: https://savannah.gnu.org/forum/forum.php?forum_id=8408

The bug-39055.patch is removed since it seems to be integrated in the
2.1 release.

Neither release notes seems to mention API breaks, so it seems ok to
go from the 1.x branch to the 2.x branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11113
base-commit: a190cb7636ff57737fae695c043805f1536aaefe
