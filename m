From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factoriolab: 4.16.11 -> 4.16.12
Date: Tue, 22 Dec 2026 00:12:56 +0000
Message-ID: <605778.patch.53f5ecdbe4a8@nixpkgs.nixlore.dev>
In-Reply-To: <605778@nixpkgs.nixlore.dev>
References: <605778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605778/commits/53f5ecdbe4a83e4dde5f377318bec80d2f3974fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factoriolab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
index 7aed48894ff0..647ecbe7f390 100644
--- a/pkgs/by-name/fa/factoriolab/package.nix
+++ b/pkgs/by-name/fa/factoriolab/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage rec {
   pname = "factoriolab";
-  version = "4.16.11";
+  version = "4.16.12";
 
   src = fetchFromGitHub {
     owner = "factoriolab";
     repo = "factoriolab";
     tag = "v${version}";
-    hash = "sha256-MAAHkotob7iJprflI3XvV7v9b6MTbVzA7TYGBBAdQP8=";
+    hash = "sha256-lwHwtG2eL6m4Enfv0htN3jhm0zOTXx7Pv7oL+k5cEbs=";
     fetchLFS = true;
   };
   nativeBuildInputs = [
