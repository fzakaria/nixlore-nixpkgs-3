From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammaray: 3.4.1 -> 3.5.0
Date: Fri, 18 Dec 2026 23:20:56 +0000
Message-ID: <604442.patch.cd4c2bacb6e5@nixpkgs.nixlore.dev>
In-Reply-To: <604442@nixpkgs.nixlore.dev>
References: <604442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604442/commits/cd4c2bacb6e524e67b5bdda1a9d1e4f9abf3f10d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammaray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gammaray/package.nix b/pkgs/by-name/ga/gammaray/package.nix
index 8debcafd17ce..56e59d4d56c4 100644
--- a/pkgs/by-name/ga/gammaray/package.nix
+++ b/pkgs/by-name/ga/gammaray/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammaray";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JgAzrYjLLa8R2SRBLfWYhizNUoF/tb9TbBdzzLNOqtE=";
+    hash = "sha256-iKGrpKVyVOWim710L8EYMVm8UY9arM4rphY0sti+Mrc=";
   };
 
   nativeBuildInputs = [
