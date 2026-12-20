From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kagglesdk: 0.1.39 -> 0.1.40
Date: Sun, 20 Dec 2026 18:48:00 +0000
Message-ID: <605163.patch.c978dcce0942@nixpkgs.nixlore.dev>
In-Reply-To: <605163@nixpkgs.nixlore.dev>
References: <605163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605163/commits/c978dcce0942b030722fa6e7204d610213d914ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kagglesdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kagglesdk/default.nix b/pkgs/development/python-modules/kagglesdk/default.nix
index 10ecd533c2e5..added104ee27 100644
--- a/pkgs/development/python-modules/kagglesdk/default.nix
+++ b/pkgs/development/python-modules/kagglesdk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglesdk";
-  version = "0.1.39";
+  version = "0.1.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kaggle-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mEAfsHhN+xPW0gMxw+U19MGrUE6nHFYm9ScKLDwyPkw=";
+    hash = "sha256-TKKVOGm4a7avvcRD04PjXJISGulnnPE8QXwobnA+J2Y=";
   };
 
   build-system = [
