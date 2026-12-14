From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sofar-modbus: 0.34.0 -> 0.35.2b1
Date: Mon, 14 Dec 2026 06:14:43 +0000
Message-ID: <602207.patch.091fc8f3934b@nixpkgs.nixlore.dev>
In-Reply-To: <602207@nixpkgs.nixlore.dev>
References: <602207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602207/commits/091fc8f3934be1348a98088295364b683b991ae1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sofar-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index 6d37eec183f1..7d81cc4ec776 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.34.0";
+  version = "0.35.2b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-8oe4Z/zvOQHpAQqMQ5PKMxaC5Zs+rFLsjzZjVX0pzlE=";
+    hash = "sha256-c0wFuz5z4EzsXM5CrAAZOL0EgRvYOs0PrjNIBAFWPxo=";
   };
 
   nativeBuildInputs = [
