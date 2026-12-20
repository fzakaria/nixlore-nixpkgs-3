From: "leha44581" <leha55481@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubyz: 0.4.2 -> 0.5.0
Date: Sun, 20 Dec 2026 04:13:32 +0000
Message-ID: <604934.patch.056951c09b05@nixpkgs.nixlore.dev>
In-Reply-To: <604934@nixpkgs.nixlore.dev>
References: <604934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604934/commits/056951c09b058c9118c2c0bd8d730c1096840175
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubyz/libs.nix    | 2 +-
 pkgs/by-name/cu/cubyz/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
index 71a2908026d4..2e8deea829f9 100644
--- a/pkgs/by-name/cu/cubyz/libs.nix
+++ b/pkgs/by-name/cu/cubyz/libs.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "12";
+  version = "0.4.1";
   pname = "cubyz-libs";
   src = fetchFromGitHub {
     owner = "pixelguys";
diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
index 7ca8e06d8e07..08ccdc512520 100644
--- a/pkgs/by-name/cu/cubyz/package.nix
+++ b/pkgs/by-name/cu/cubyz/package.nix
@@ -17,7 +17,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.4.2";
+  version = "0.5.0";
   pname = "cubyz";
   src = fetchFromGitHub {
     owner = "pixelguys";
