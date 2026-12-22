From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.30.15 -> 1.30.18
Date: Tue, 22 Dec 2026 05:15:27 +0000
Message-ID: <605858.patch.ff14ca17a88d@nixpkgs.nixlore.dev>
In-Reply-To: <605858@nixpkgs.nixlore.dev>
References: <605858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605858/commits/ff14ca17a88d7acee4ceead1a431c6ac055a750b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 637936e782d8..3b0f332faea8 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.30.15";
+  version = "1.30.18";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-1GicmsFG3Wc+4fV5cuaqE2aoDfYFYrngcvo5BOwMsqc=";
+    hash = "sha256-kQ8dDVBUDI4NwU/On2pq7qs7X4GLbb/P4DRRNiXDR8Y=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
