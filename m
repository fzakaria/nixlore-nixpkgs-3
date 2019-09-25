From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages: Update melpa
Date: Wed, 25 Sep 2019 18:42:46 +0000
Message-ID: <69425.patch.8d2e9570feff@nixpkgs.nixlore.dev>
In-Reply-To: <69425@nixpkgs.nixlore.dev>
References: <69425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69425/commits/8d2e9570feff363148dd3c28e23a8890828fdb2b
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Via `update-melpa` script.

This also fixes the previous update which contained several "No space
left on device" errors.
---
 .../emacs-modes/recipes-archive-melpa.json    | 1375 ++++++++++-------
 1 file changed, 859 insertions(+), 516 deletions(-)

[nixlore: this patch is 314634 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/8d2e9570feff363148dd3c28e23a8890828fdb2b.patch
