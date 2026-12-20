From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.docling-core: 2.105.0 -> 2.110.0
Date: Sun, 20 Dec 2026 18:31:31 +0000
Message-ID: <605155.patch.12a5db00da8a@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/12a5db00da8aea59f775d0778c41da9b4b3ff144
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220183131.l7c-40U_WsG8AmgvTjq_82U0QCzfGbXimdvAOl7BLiQ@z>

---
 pkgs/development/python-modules/docling-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 53de7b5edf81..d069a29bc344 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-core";
-  version = "2.105.0";
+  version = "2.110.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1e98ahll1NI6tklVmglTtbKzEFNQNqkniG5NhlcQ3d8=";
+    hash = "sha256-xJntt8uAztNJ2c2y3xNe1QRENv7kVVqV9D74mFGot3Q=";
   };
 
   build-system = [
