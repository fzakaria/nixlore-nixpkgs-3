From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyline: 1.11.0 -> 1.12.0
Date: Wed, 30 Dec 2026 18:02:19 +0000
Message-ID: <609513.patch.dad76cc0931f@nixpkgs.nixlore.dev>
In-Reply-To: <609513@nixpkgs.nixlore.dev>
References: <609513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609513/commits/dad76cc0931f19f9b2747114029cba4d84ad7951
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
index 7d4d69909634..9a18929d82d9 100644
--- a/pkgs/by-name/fl/flyline/package.nix
+++ b/pkgs/by-name/fl/flyline/package.nix
@@ -8,15 +8,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "flyline";
-  version = "1.11.0";
+  version = "1.12.0";
   src = fetchFromGitHub {
     owner = "HalFrgrd";
     repo = "flyline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZK8qhsQ6FFCzGSQ/eaT/l3zSYe2UP/v/bmv8zPNwgTs=";
+    hash = "sha256-oJRL4IIWvTogqjmqbnCY2SY/LYWMIJtRWc4VaV9fbEs=";
   };
 
-  cargoHash = "sha256-HP03rAvGZDEQIWKGOtOdGISbU6LNJhI3eyE2GzYFcW8=";
+  cargoHash = "sha256-zuYcgyxPqEM8ZH3RaF1EvlsAd8ohqnD3keMb+eMCumU=";
 
   checkFlags = [
     # docker_integration_tests fails
