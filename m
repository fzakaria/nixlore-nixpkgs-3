From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboostWithCuda: 3.0.5 -> 3.5.0
Date: Sat, 18 Oct 2025 03:39:59 +0000
Message-ID: <453110.patch.3861a3c827cd@nixpkgs.nixlore.dev>
In-Reply-To: <453110@nixpkgs.nixlore.dev>
References: <453110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453110/commits/3861a3c827cd779bf7769ce85f88b9659f664038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index a7ad4b644c32..0b46e65bb601 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -46,7 +46,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + "xgboost";
-  version = "3.0.5";
+  version = "3.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     repo = "xgboost";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
+    hash = "sha256-73VCFnxNzsqsg0f8mWXRyt0W59TdSu/EuevosWw7HwQ=";
   };
 
   nativeBuildInputs = [
