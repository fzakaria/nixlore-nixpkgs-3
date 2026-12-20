From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-backgroundremoval: 1.4.1 -> 2.1.0
Date: Sun, 20 Dec 2026 09:45:29 +0000
Message-ID: <605010.patch.e8ec8216dba5@nixpkgs.nixlore.dev>
In-Reply-To: <605010@nixpkgs.nixlore.dev>
References: <605010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605010/commits/e8ec8216dba578bdb858fe6f73f12c1da8af3875
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-backgroundremoval/package.nix                 | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
index 93535c137760..1febaecaa1f0 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-backgroundremoval";
-  version = "1.4.1";
+  version = "2.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "occ-ai";
     repo = "obs-backgroundremoval";
     tag = finalAttrs.version;
-    hash = "sha256-ND4owZCJvJmpuyYY5svGezVvid+Pi9hgU2W8EUv597s=";
+    hash = "sha256-Otx9vd++2n2wl0kjnPIGUAOGnzs7DWtkRG3MwWzpmiY=";
   };
 
   nativeBuildInputs = [
