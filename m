From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbfc-linux: 0.5.4 -> 1.3.0
Date: Mon, 28 Dec 2026 17:52:38 +0000
Message-ID: <608593.patch.2f2cf03ba543@nixpkgs.nixlore.dev>
In-Reply-To: <608593@nixpkgs.nixlore.dev>
References: <608593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608593/commits/2f2cf03ba543d6ac3d80ba54a81da69b4a732366
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbfc-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
index f60301d1222e..344ce8f6d4cf 100644
--- a/pkgs/by-name/nb/nbfc-linux/package.nix
+++ b/pkgs/by-name/nb/nbfc-linux/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbfc-linux";
-  version = "0.5.4";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "nbfc-linux";
     repo = "nbfc-linux";
     tag = finalAttrs.version;
-    hash = "sha256-h+fdZ7U0jAfN4c41KVm7+519yzBzO6p/B5xQgOWJwwM=";
+    hash = "sha256-P68Acvz0ZQTj15aVyzY3k8zH0qtuV3YLT8dsx258juw=";
   };
 
   nativeBuildInputs = [
