From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypyllant: 0.9.23 -> 0.9.24
Date: Mon, 28 Dec 2026 22:58:48 +0000
Message-ID: <608704.patch.27e89c86fc9d@nixpkgs.nixlore.dev>
In-Reply-To: <608704@nixpkgs.nixlore.dev>
References: <608704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608704/commits/27e89c86fc9dc4682bba366309562d6df005c23f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypyllant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
index c24ec5b6e76e..924cb7ccfe9c 100644
--- a/pkgs/development/python-modules/mypyllant/default.nix
+++ b/pkgs/development/python-modules/mypyllant/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mypyllant";
-  version = "0.9.23";
+  version = "0.9.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "myPyllant";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wJsqjdRu6o53iZHVGiLOoP+4Ih3ne3HnGWb+atxE7g4=";
+    hash = "sha256-3XlrrxktvL6OnzH2gYXy2NXZbkfw01TPVsCut9WVmEw=";
   };
 
   build-system = [
