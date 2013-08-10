From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] removing existing plone packages
Date: Sat, 10 Aug 2013 01:10:36 +0000
Message-ID: <815.patch.a646dee02737@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815/commits/a646dee027375c84962d71598324d8e19a8c18d1
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/plone/4.1.nix | 5141 --------------------------
 pkgs/development/web/plone/4.2.nix | 5394 ---------------------------
 pkgs/development/web/plone/4.3.nix | 5532 ----------------------------
 pkgs/top-level/all-packages.nix    |   15 -
 4 files changed, 16082 deletions(-)
 delete mode 100644 pkgs/development/web/plone/4.1.nix
 delete mode 100644 pkgs/development/web/plone/4.2.nix
 delete mode 100644 pkgs/development/web/plone/4.3.nix

[nixlore: this patch is 544042 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/plone/4.1.nix b/pkgs/development/web/plone/4.1.nix
diff --git a/pkgs/development/web/plone/4.2.nix b/pkgs/development/web/plone/4.2.nix
diff --git a/pkgs/development/web/plone/4.3.nix b/pkgs/development/web/plone/4.3.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a646dee027375c84962d71598324d8e19a8c18d1.patch
