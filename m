From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpegthumbnailer: 2.4.2 -> 2.4.3
Date: Fri, 25 Dec 2026 13:51:16 +0000
Message-ID: <607225.patch.44ed29e21fd7@nixpkgs.nixlore.dev>
In-Reply-To: <607225@nixpkgs.nixlore.dev>
References: <607225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607225/commits/44ed29e21fd71cc9373e71d6c2fee868f21cdf59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpegthumbnailer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
index 420def1d2077..35ecc3404158 100644
--- a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
+++ b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ffmpegthumbnailer";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "dirkvdb";
     repo = "ffmpegthumbnailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dRZQPws0iBzO/nMHCZYuO02VRkoAFUWebq9B43beYvY=";
+    hash = "sha256-QCPzqOWNlGocovd1C9CALGp/zYJgEz30+4T8o0usn9Q=";
   };
 
   nativeBuildInputs = [
