From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.magic-filter: 1.0.12 -> 2.0.0
Date: Mon, 14 Dec 2026 15:23:26 +0000
Message-ID: <602361.patch.eff0e3d329b2@nixpkgs.nixlore.dev>
In-Reply-To: <602361@nixpkgs.nixlore.dev>
References: <602361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602361/commits/eff0e3d329b2bdaa9bb06a97e313621daf68bb46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magic-filter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/magic-filter/default.nix b/pkgs/development/python-modules/magic-filter/default.nix
index 1f61bd7b2a16..e6ce6dfa127b 100644
--- a/pkgs/development/python-modules/magic-filter/default.nix
+++ b/pkgs/development/python-modules/magic-filter/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "magic-filter";
-  version = "1.0.12";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiogram";
     repo = "magic-filter";
     tag = "v${version}";
-    hash = "sha256-MSYIZ/bzngRu6mG3EGblUotSCA+6bi+l3EymFA8NRZA=";
+    hash = "sha256-frlIH8BM8tDaM/aygVsMfxdtogX+bUC+M2hn8Ew0BQA=";
   };
 
   postPatch = ''
