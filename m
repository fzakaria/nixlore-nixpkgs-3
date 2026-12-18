From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslscan: 2.2.4 -> 2.2.5
Date: Fri, 18 Dec 2026 06:58:50 +0000
Message-ID: <604081.patch.7ae584ee1774@nixpkgs.nixlore.dev>
In-Reply-To: <604081@nixpkgs.nixlore.dev>
References: <604081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604081/commits/7ae584ee177411265220d7b4bbc1c96673057ac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslscan/package.nix b/pkgs/by-name/ss/sslscan/package.nix
index 1e4220e7cf11..11e4425222fc 100644
--- a/pkgs/by-name/ss/sslscan/package.nix
+++ b/pkgs/by-name/ss/sslscan/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslscan";
-  version = "2.2.4";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "rbsec";
     repo = "sslscan";
     tag = finalAttrs.version;
-    hash = "sha256-P73uxrC5HYbZkK5CAVdAMFDUF1C84i661UeqdhF6ry4=";
+    hash = "sha256-+viH4haznScwHnyLpTaf0Q7isBvh7ToeT7AZaoF6Yh4=";
   };
 
   buildInputs = [
