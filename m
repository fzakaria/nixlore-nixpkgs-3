From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: 2.25.5 -> 2.26.0
Date: Thu, 31 Dec 2026 15:20:59 +0000
Message-ID: <609865.patch.0d657bd74d89@nixpkgs.nixlore.dev>
In-Reply-To: <609865@nixpkgs.nixlore.dev>
References: <609865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609865/commits/0d657bd74d893c4d55414fe8a7ff968cb5cb9238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ad228acaa1d6f85818bd221648fa714e8cca1cf)
---
 pkgs/by-name/wo/wowup-cf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index fa2829521bf1..542830d846fa 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.25.5";
+  version = "2.26.0";
   pname = "wowup-cf";
 
   src = fetchurl {
     url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
-    hash = "sha256-OHeSxDwTWd3DXmeBAAoG/w/Dj7VXhdwCmn2X9PE6SDk=";
+    hash = "sha256-rJkYrVLZxqo06dvYH4MDQjiMmi0egqdpStIiHe3eDU4=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
