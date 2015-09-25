From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] change maintainer
Date: Fri, 25 Sep 2015 09:37:24 +0000
Message-ID: <10052.patch.39d4483b06aa@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/39d4483b06aa07089cc75df86a11bda4f970a151
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/morphis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index a70a9572e0ac..282be31bfbd0 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -20,7 +20,7 @@ pythonPackages.buildPythonPackage rec {
   meta = {
     homepage = http://morph.is;
     description = "A distributed datastore";
-    maintainers = [ lib.maintainers.madjar ];
+    maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
     platforms = lib.platforms.all;
   };
 }
