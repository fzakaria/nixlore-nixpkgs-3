From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atril: 1.28.8 -> 1.28.10
Date: Thu, 24 Dec 2026 06:45:13 +0000
Message-ID: <606799.patch.878e828fa5ff@nixpkgs.nixlore.dev>
In-Reply-To: <606799@nixpkgs.nixlore.dev>
References: <606799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606799/commits/878e828fa5ff0fb0e315cf32e4acd7c5ac6e8137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atril/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atril/package.nix b/pkgs/by-name/at/atril/package.nix
index 47db83440bd9..e55d6d51f1f6 100644
--- a/pkgs/by-name/at/atril/package.nix
+++ b/pkgs/by-name/at/atril/package.nix
@@ -34,14 +34,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atril";
-  version = "1.28.8";
+  version = "1.28.10";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "atril";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-NvKiYL7kSNDNCp4SW+2eQjrOObvOCYRG6WuElgZplqQ=";
+    hash = "sha256-qpywdNiwfasw8rrqtuBV7x/XTbEvztAGGUpHax1fajc=";
   };
 
   nativeBuildInputs = [
