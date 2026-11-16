From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coloraide: 8.14 -> 8.17.2
Date: Mon, 16 Nov 2026 04:16:03 +0000
Message-ID: <588885.patch.b0107e4d13db@nixpkgs.nixlore.dev>
In-Reply-To: <588885@nixpkgs.nixlore.dev>
References: <588885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588885/commits/b0107e4d13db50dd21d25ac55ca1089d5589947e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloraide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
index 60dbabd52364..21df1fdfe387 100644
--- a/pkgs/development/python-modules/coloraide/default.nix
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -7,7 +7,7 @@
   typing-extensions,
 }:
 let
-  version = "8.14";
+  version = "8.17.2";
 in
 buildPythonPackage {
   pname = "coloraide";
@@ -18,7 +18,7 @@ buildPythonPackage {
     owner = "facelessuser";
     repo = "coloraide";
     tag = version;
-    hash = "sha256-a47ccWCixhORgNuo5QZUp4b8Sog0yQYk4jTi1gpksDo=";
+    hash = "sha256-iTErt+/Hwhj2EJmtCx6Yq2wPucSMHl7n2cA6PzNfos8=";
   };
 
   build-system = [
