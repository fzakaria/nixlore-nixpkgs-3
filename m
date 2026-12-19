From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: 26.2 -> 26.2.1
Date: Sat, 19 Dec 2026 15:19:37 +0000
Message-ID: <604703.patch.f50febdc0f53@nixpkgs.nixlore.dev>
In-Reply-To: <604703@nixpkgs.nixlore.dev>
References: <604703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604703/commits/f50febdc0f53e061948b58d1328c298d0c16c6ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-init/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-init/package.nix b/pkgs/by-name/cl/cloud-init/package.nix
index 36d479effc58..d18c7e540e21 100644
--- a/pkgs/by-name/cl/cloud-init/package.nix
+++ b/pkgs/by-name/cl/cloud-init/package.nix
@@ -20,7 +20,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloud-init";
-  version = "26.2";
+  version = "26.2.1";
   pyproject = false;
 
   namePrefix = "";
@@ -29,7 +29,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "canonical";
     repo = "cloud-init";
     tag = finalAttrs.version;
-    hash = "sha256-OFgn1zOoWivNB5JPszFjhSzmILDRJ9aR9A9y81oBwMk=";
+    hash = "sha256-zEq09q3dAKq98udS28/2sypw/FEKF2EBzlHY26bj26s=";
   };
 
   patches = [
