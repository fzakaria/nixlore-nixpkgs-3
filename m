From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.mypyllant: 0.9.19 -> 0.9.23
Date: Sat, 19 Dec 2026 14:11:10 +0000
Message-ID: <604670.patch.13fa699f13cc@nixpkgs.nixlore.dev>
In-Reply-To: <604670@nixpkgs.nixlore.dev>
References: <604670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604670/commits/13fa699f13cc1028e96eb3ea0ca21387de54747c
X-GitHub-Login: mupdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypyllant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
index 42a450dfcfc0..c24ec5b6e76e 100644
--- a/pkgs/development/python-modules/mypyllant/default.nix
+++ b/pkgs/development/python-modules/mypyllant/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mypyllant";
-  version = "0.9.19";
+  version = "0.9.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "myPyllant";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-keY3pnfWB6e+cCSGeX0BS6lvYYEA5e7hdhlZM3rPCkI=";
+    hash = "sha256-wJsqjdRu6o53iZHVGiLOoP+4Ih3ne3HnGWb+atxE7g4=";
   };
 
   build-system = [
