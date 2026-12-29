From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf-buildsystem: 1.10 -> 1.11
Date: Tue, 29 Dec 2026 01:11:56 +0000
Message-ID: <608760.patch.6ef243294ab4@nixpkgs.nixlore.dev>
In-Reply-To: <608760@nixpkgs.nixlore.dev>
References: <608760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608760/commits/6ef243294ab42c0fa231f2b72eaaa717d37b2a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsurf-buildsystem/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netsurf-buildsystem/package.nix b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
index 2d5315d8c63b..a488f7da01b0 100644
--- a/pkgs/by-name/ne/netsurf-buildsystem/package.nix
+++ b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netsurf-buildsystem";
-  version = "1.10";
+  version = "1.11";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/buildsystem-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PT451WnkRnfEsXkSm95hTGV5jis+YlMWAjnR/W6uTXk=";
+    hash = "sha256-lm/KfsGie0cd0a5pHZorRvh+YaybW3XljAEWiDqN57c=";
   };
 
   strictDeps = true;
