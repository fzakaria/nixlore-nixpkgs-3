From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-async: 8.1.4 -> 8.1.8
Date: Sun, 27 Dec 2026 11:26:32 +0000
Message-ID: <608010.patch.4c064e11282d@nixpkgs.nixlore.dev>
In-Reply-To: <608010@nixpkgs.nixlore.dev>
References: <608010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608010/commits/4c064e11282d2d33802f93bcb3437ae0c304181a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lifx-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
index b45ba06b406a..4d9a4d193ada 100644
--- a/pkgs/development/python-modules/lifx-async/default.nix
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-async";
-  version = "8.1.4";
+  version = "8.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZbaSVqPs8c7UOsiYy6iuZbTjLrh5L5cSP2/09McNmds=";
+    hash = "sha256-l7mme1Lv1P60nhT0Ep454bacGF8/sQVhtPjk08OW0+o=";
   };
 
   build-system = [ hatchling ];
