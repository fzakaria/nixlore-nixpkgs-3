From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.theben-conexa-smgw: 0.4.4 -> 0.4.5
Date: Thu, 17 Dec 2026 09:16:43 +0000
Message-ID: <603601.patch.2e2bebe076e9@nixpkgs.nixlore.dev>
In-Reply-To: <603601@nixpkgs.nixlore.dev>
References: <603601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603601/commits/2e2bebe076e91ed791772bfe88e031e1c237327a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/theben-conexa-smgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/theben-conexa-smgw/default.nix b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
index cb3ccde66653..0898e339bcf4 100644
--- a/pkgs/development/python-modules/theben-conexa-smgw/default.nix
+++ b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "theben-conexa-smgw";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "michael.dluhosch";
     repo = "theben-conexa-smgw";
     tag = finalAttrs.version;
-    hash = "sha256-tYi5ZDSy52+0UCT49ATeTknxDDsNFf6aqwiwpMJUI7U=";
+    hash = "sha256-Cs6Vg0D/VodsHh6xLglYoBnoHPr2QLBf+dii/P6et/I=";
   };
 
   build-system = [
