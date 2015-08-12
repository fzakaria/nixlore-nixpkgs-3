From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added pafy package to top-level
Date: Wed, 12 Aug 2015 03:04:42 +0000
Message-ID: <9211.patch.2fbad72de42d@nixpkgs.nixlore.dev>
In-Reply-To: <9211@nixpkgs.nixlore.dev>
References: <9211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9211/commits/2fbad72de42d8508122263b04899be6e71be542d
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b622239709f..25ee05998f95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15104,6 +15104,7 @@ let
   mg = callPackage ../applications/editors/mg { };
 
   mps-youtube = python3Packages.mps-youtube;
+  pafy = python3Packages.pafy;
 
   # Attributes for backward compatibility.
   adobeReader = adobe-reader;
