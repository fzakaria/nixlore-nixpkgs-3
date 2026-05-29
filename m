From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgbinder: 1.1.45 -> 1.1.57
Date: Fri, 29 May 2026 12:42:11 +0000
Message-ID: <525556.patch.5ad2a1dc5217@nixpkgs.nixlore.dev>
In-Reply-To: <525556@nixpkgs.nixlore.dev>
References: <525556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525556/commits/5ad2a1dc5217315b9fe66e3b34f82acd5337d6e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgbinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgbinder/package.nix b/pkgs/by-name/li/libgbinder/package.nix
index 1bc1286f9da6..1c6a8c20cc02 100644
--- a/pkgs/by-name/li/libgbinder/package.nix
+++ b/pkgs/by-name/li/libgbinder/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgbinder";
-  version = "1.1.45";
+  version = "1.1.57";
 
   src = fetchFromGitHub {
     owner = "mer-hybris";
     repo = "libgbinder";
     rev = finalAttrs.version;
-    sha256 = "sha256-YOkId2FlLSc+UZ+q8X8E2RwE3QlqBJOS7sjVviwwKJM=";
+    sha256 = "sha256-Oqj0PPbmHvLxxcGy7X+KaXzTesOM4ZmHNDs1qi2RkZA=";
   };
 
   outputs = [
