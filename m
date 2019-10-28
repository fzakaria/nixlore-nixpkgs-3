From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melpa-packages: 2019-10-24
Date: Mon, 28 Oct 2019 16:23:49 +0000
Message-ID: <72177.patch.eb0e90172307@nixpkgs.nixlore.dev>
In-Reply-To: <72177@nixpkgs.nixlore.dev>
References: <72177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72177/commits/eb0e901723070464c1c6511a92f5cd46d81b9772
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bb70c87226660d89ac3c02ba14954bd37c66909)

emacsPackages.lua-mode fails to build. Update fixes that.
---
 .../emacs-modes/recipes-archive-melpa.json    | 6667 ++++++++++-------
 1 file changed, 3848 insertions(+), 2819 deletions(-)

[nixlore: this patch is 369113 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/eb0e901723070464c1c6511a92f5cd46d81b9772.patch
