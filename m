From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alibuild: 1.17.48 -> 2.0.8
Date: Fri, 13 Nov 2026 15:34:32 +0000
Message-ID: <587728.patch.759946711b9f@nixpkgs.nixlore.dev>
In-Reply-To: <587728@nixpkgs.nixlore.dev>
References: <587728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587728/commits/759946711b9f6a93a6544edad13ad31214e2d6f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alibuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alibuild/package.nix b/pkgs/by-name/al/alibuild/package.nix
index 75a73ca3875d..e21eaeaa29a9 100644
--- a/pkgs/by-name/al/alibuild/package.nix
+++ b/pkgs/by-name/al/alibuild/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "alibuild";
-  version = "1.17.48";
+  version = "2.0.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uxATZVPvdk5TICoSc2yRwRxBNRRd5UC888YWyHv/4tA=";
+    hash = "sha256-j9R+LBKmSg9vCbEq01LCZSb/nyTTSkTziq3YbBgV3yk=";
   };
 
   build-system = with python3Packages; [
