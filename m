From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpinator: 2.0.9 -> 2.0.10
Date: Sun, 20 Dec 2026 09:03:14 +0000
Message-ID: <604990.patch.9e56e5730596@nixpkgs.nixlore.dev>
In-Reply-To: <604990@nixpkgs.nixlore.dev>
References: <604990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604990/commits/9e56e573059661a4c71b484d73dd883d2fa30030
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/warpinator/compare/2.0.9...2.0.10
---
 pkgs/by-name/wa/warpinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index ba299b665719..c711d2f542d8 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "warpinator";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = finalAttrs.version;
-    hash = "sha256-ImRacQ2DjUhNiCML88iHR25gyokcmvSGbpFYoxF3M+k=";
+    hash = "sha256-4TW21nsvpPrQmoj84qGyPzv7LcoElkQQYIJNgK6vS4M=";
   };
 
   nativeBuildInputs = [
