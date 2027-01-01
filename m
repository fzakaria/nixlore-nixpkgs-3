From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.customtkinter: 5.2.2 -> 6.0.0
Date: Fri, 01 Jan 2027 23:22:19 +0000
Message-ID: <610352.patch.58cfb625438f@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/58cfb625438fce897485c856b27137914c72ed61
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/customtkinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
index f085103a48af..4870506300a3 100644
--- a/pkgs/development/python-modules/customtkinter/default.nix
+++ b/pkgs/development/python-modules/customtkinter/default.nix
@@ -10,7 +10,7 @@
 }:
 let
   pname = "customtkinter";
-  version = "5.2.2";
+  version = "6.0.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -20,7 +20,7 @@ buildPythonPackage {
     owner = "TomSchimansky";
     repo = "CustomTkinter";
     tag = "v${version}";
-    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
+    hash = "sha256-rRkqyyWxWmJqXS9dT/T5K99+AGY6xDjtrKLRG/Yo7tc=";
   };
 
   build-system = [
