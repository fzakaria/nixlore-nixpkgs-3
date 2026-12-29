From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.theben-conexa-smgw: 0.4.5 -> 0.4.7
Date: Tue, 29 Dec 2026 15:48:13 +0000
Message-ID: <608980.patch.a9cc9c797947@nixpkgs.nixlore.dev>
In-Reply-To: <608980@nixpkgs.nixlore.dev>
References: <608980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608980/commits/a9cc9c7979471425d6dd23ab88dad1755926f2cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/theben-conexa-smgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/theben-conexa-smgw/default.nix b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
index 0898e339bcf4..e9d776ad2b62 100644
--- a/pkgs/development/python-modules/theben-conexa-smgw/default.nix
+++ b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "theben-conexa-smgw";
-  version = "0.4.5";
+  version = "0.4.7";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "michael.dluhosch";
     repo = "theben-conexa-smgw";
     tag = finalAttrs.version;
-    hash = "sha256-Cs6Vg0D/VodsHh6xLglYoBnoHPr2QLBf+dii/P6et/I=";
+    hash = "sha256-yKyhKQaXaqPYKiCIr9VDUpYUUIVO6RUh2fcY3scRl7o=";
   };
 
   build-system = [
