From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meeko: 0.8.0 -> 0.9.0
Date: Fri, 25 Dec 2026 11:00:33 +0000
Message-ID: <607183.patch.b77757b0247d@nixpkgs.nixlore.dev>
In-Reply-To: <607183@nixpkgs.nixlore.dev>
References: <607183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607183/commits/b77757b0247d2e602cc7071a5bc52bf870b7bf63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meeko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index b153336a17ba..13c808b17a0c 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "meeko";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "forlilab";
     repo = "Meeko";
     tag = "v${version}";
-    hash = "sha256-gtYh61HLyaUdjaJPZ1GSA0uN6QoHOYa92m+NQKSF4ds=";
+    hash = "sha256-Rl+AFqYUAXiCNIX8kgKhIBaNmrBT5jptaaqWORAJZB8=";
   };
 
   build-system = [
