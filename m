From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoc: 1.30.9 -> 2.6.1
Date: Sun, 20 Dec 2026 10:34:01 +0000
Message-ID: <605022.patch.6aa8a5d2b795@nixpkgs.nixlore.dev>
In-Reply-To: <605022@nixpkgs.nixlore.dev>
References: <605022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605022/commits/6aa8a5d2b795d0a34b8ca13f8470c59f3d03bc92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
index b5f1754a4a29..c75e66f1acc8 100644
--- a/pkgs/by-name/mo/mongoc/package.nix
+++ b/pkgs/by-name/mo/mongoc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mongoc";
-  version = "1.30.9";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-c-driver";
     tag = finalAttrs.version;
-    hash = "sha256-5msXPEt4a/Q/LDSowf2Eu2HD7ktrTrB9Adi/PtPIs5o=";
+    hash = "sha256-TGuRtAb9kOlJH3rWuTcF8ZXiSgZoU/4pwJCFjsEitco=";
   };
 
   nativeBuildInputs = [
