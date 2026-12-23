From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdr: 0.2.5 -> 0.3.0
Date: Wed, 23 Dec 2026 02:21:32 +0000
Message-ID: <606244.patch.760fa63718fe@nixpkgs.nixlore.dev>
In-Reply-To: <606244@nixpkgs.nixlore.dev>
References: <606244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606244/commits/760fa63718fef41d39cc65fc368532d33dac6b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdr/package.nix b/pkgs/by-name/md/mdr/package.nix
index 7ca21e59f5f2..08d31de5100b 100644
--- a/pkgs/by-name/md/mdr/package.nix
+++ b/pkgs/by-name/md/mdr/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdr";
-  version = "0.2.5";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "MichaelMure";
     repo = "mdr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ibM3303pXnseAFP9qFTOzj0G/SxRPX+UeRfbJ+MCABk=";
+    sha256 = "sha256-A88/7YOGOcux96gTqlU/tIJRKfG6DVStXkLc6D7IEFY=";
   };
 
-  vendorHash = "sha256-5jzU4EybEGKoEXCFhnu7z4tFRS9fgf2wJXhkvigRM0E=";
+  vendorHash = "sha256-2z0uQE0eZci+2tlEOMwy+vNaoXiZPgvw6E+XW+o3OHw=";
 
   ldflags = [
     "-s"
