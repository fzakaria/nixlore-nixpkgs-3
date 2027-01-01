From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-tuna: 1.9.12 -> 1.9.13
Date: Fri, 01 Jan 2027 21:38:18 +0000
Message-ID: <610305.patch.d13c2a08329a@nixpkgs.nixlore.dev>
In-Reply-To: <610305@nixpkgs.nixlore.dev>
References: <610305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610305/commits/d13c2a08329a9c032f23b02557d72ddd7c32c72b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ob/obs-studio-plugin-set/plugins/obs-tuna/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-tuna/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-tuna/package.nix
index 7a6a303ecb47..3ed9eebeafbd 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-tuna/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-tuna/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-tuna";
-  version = "1.9.12";
+  version = "1.9.13";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "univrsal";
     repo = "tuna";
     tag = finalAttrs.version;
-    hash = "sha256-Y7jU3toJgDWf4vvqCmrDGm7q0VL43oTI7ZTlN64CRrM=";
+    hash = "sha256-at8fHJgatenAF5xe71UbQoOmVccz+h8CToLNmc5Q5ZE=";
   };
 
   cmakeFlags = [
