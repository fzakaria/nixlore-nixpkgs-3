From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewaita: 1.1.8 -> 1.1.9
Date: Fri, 01 Jan 2027 09:47:58 +0000
Message-ID: <610095.patch.a63ccd3fe572@nixpkgs.nixlore.dev>
In-Reply-To: <610095@nixpkgs.nixlore.dev>
References: <610095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610095/commits/a63ccd3fe572f8ad74ecafc4ddcd34fcfb6d74de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 54f834a00b58..b1cc306f0d7f 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -17,7 +17,7 @@
   nix-update-script,
 }:
 let
-  version = "1.1.8";
+  version = "1.1.9";
 in
 python3Packages.buildPythonApplication {
   pname = "rewaita";
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication {
     owner = "SwordPuffin";
     repo = "Rewaita";
     tag = "v${version}";
-    hash = "sha256-HrgNQbNsLPEXeRXCdczaTqNIP2Wy/JHmYzTaZFM9eTQ=";
+    hash = "sha256-ks4PK+4sLv1rsDHoEjwSbHcN+wRTm/zq6wIanzw3PJg=";
   };
 
   nativeBuildInputs = [
