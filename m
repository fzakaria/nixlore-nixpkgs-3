From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradia: 1.13.0 -> 1.14.0
Date: Sat, 26 Dec 2026 22:32:02 +0000
Message-ID: <607799.patch.70cc6236d02a@nixpkgs.nixlore.dev>
In-Reply-To: <607799@nixpkgs.nixlore.dev>
References: <607799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607799/commits/70cc6236d02acf7b33942e6609b3df9beb72ba01
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
index e9a7906e15ec..66b399d3b9cb 100644
--- a/pkgs/by-name/gr/gradia/package.nix
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -24,14 +24,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gradia";
-  version = "1.13.0";
+  version = "1.14.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "AlexanderVanhee";
     repo = "Gradia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9gxxl59jceZZIja/fg7ygbhjcHUo4TEEnK/IzJLsRgM=";
+    hash = "sha256-6UJ1OFQ/RYh3b82R9P7M9e1T7rA+ESX+hNiRaCqIJ78=";
   };
 
   nativeBuildInputs = [
