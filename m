From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxr-loader: 1.1.65 -> 1.1.67
Date: Wed, 30 Dec 2026 09:57:22 +0000
Message-ID: <609371.patch.4dda89c95c50@nixpkgs.nixlore.dev>
In-Reply-To: <609371@nixpkgs.nixlore.dev>
References: <609371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609371/commits/4dda89c95c50f1335156d816d487e7bfd83bd98c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ffed57e226c0855612dda6d5130198637137f52)
---
 pkgs/by-name/op/openxr-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index 8a32f476015b..bd6a115474f9 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openxr-loader";
-  version = "1.1.65";
+  version = "1.1.67";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenXR-SDK-Source";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-NFsbjGgraHnvOHkoDbjRJn0bssT4kjUY0srjEvvdapY=";
+    hash = "sha256-dOzXG7rXADz/P+VK04VnjuichWoKRTrjF6cl6pQ0kr8=";
   };
 
   nativeBuildInputs = [
