From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.valetudo-map-parser: 0.3.7 -> 0.3.10
Date: Fri, 01 Jan 2027 03:06:44 +0000
Message-ID: <610031.patch.14e2690f0157@nixpkgs.nixlore.dev>
In-Reply-To: <610031@nixpkgs.nixlore.dev>
References: <610031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610031/commits/14e2690f015785e81358f6506ff695b30fac938b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/valetudo-map-parser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/valetudo-map-parser/default.nix b/pkgs/development/python-modules/valetudo-map-parser/default.nix
index cfcc4964f81a..d1c275486090 100644
--- a/pkgs/development/python-modules/valetudo-map-parser/default.nix
+++ b/pkgs/development/python-modules/valetudo-map-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "valetudo-map-parser";
-  version = "0.3.7";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "Python-package-valetudo-map-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y7d2wHdvysoVzGjdnF05dlhU936qC33XVSbQBJdWcRI=";
+    hash = "sha256-ubyXEDV0eRP1wnwwMCtJ+9VNnyIuVRoAB8IbEjDTTpQ=";
   };
 
   build-system = [ poetry-core ];
