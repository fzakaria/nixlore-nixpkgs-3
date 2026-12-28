From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-text-pthread: 3.0.0 -> 3.0.1
Date: Mon, 28 Dec 2026 00:02:12 +0000
Message-ID: <608280.patch.d0f3ceed9f9d@nixpkgs.nixlore.dev>
In-Reply-To: <608280@nixpkgs.nixlore.dev>
References: <608280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608280/commits/d0f3ceed9f9d84e07ff44896a349b93b55807603
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-text-pthread/package.nix                      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-text-pthread/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-text-pthread/package.nix
index 243c77888649..67087e5bd3f1 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-text-pthread/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-text-pthread/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-text-pthread";
-  version = "3.0.0";
+  version = "3.0.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "norihiro";
     repo = "obs-text-pthread";
     tag = finalAttrs.version;
-    hash = "sha256-ijyjfnYui31W7jabozNt09LE4aG+kw6JvcnzvICt6Is=";
+    hash = "sha256-4dbVHdiPGdM2FGBUQ5R18ledRIXXuJPdguOfc7xfUS0=";
   };
 
   nativeBuildInputs = [
