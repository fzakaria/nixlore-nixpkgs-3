From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sofar-modbus: 0.32.0 -> 0.33.1
Date: Mon, 14 Dec 2026 06:14:43 +0000
Message-ID: <602207.patch.0a38930e47b1@nixpkgs.nixlore.dev>
In-Reply-To: <602207@nixpkgs.nixlore.dev>
References: <602207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602207/commits/0a38930e47b19c237ca57b51aff727e5e02bdca9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sofar-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index db7ef7a8daca..46dbb5e6da62 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.32.0";
+  version = "0.33.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-4E1FpNZNBevcQzR+t3/jEbOUVy2h6+0MtNayHOnyfN8=";
+    hash = "sha256-68+6qWwc8sgbFKfDmDbsOM27giuWTht5bEDMIZpVZmc=";
   };
 
   nativeBuildInputs = [
