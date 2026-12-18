From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dstask: 1.1.0 -> 1.4.0
Date: Fri, 18 Dec 2026 22:00:11 +0000
Message-ID: <604423.patch.68a33afc0cdf@nixpkgs.nixlore.dev>
In-Reply-To: <604423@nixpkgs.nixlore.dev>
References: <604423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604423/commits/68a33afc0cdfac7bc68e86bdb51b39ce09878432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index 549c9bc6fa6f..8faae63cc20b 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dstask";
-  version = "1.1.0";
+  version = "1.4.0";
 
   nativeBuildInputs = [
     installShellFiles
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "naggie";
     repo = "dstask";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1r1r3c9o4q2TwPcCZL6yg0kaAcoGnE2MTJqpoSPrZXs=";
+    sha256 = "sha256-WCB+lNFekDXGLBNM9uefKo7Qy76JAKuy+v4NnR2ZAAg=";
   };
 
   # Set vendorHash to "sha256-bGqnBBOpBl3JOMzV1zh+wpqNStFP4q+dvMdfmUFi99s=" because dstask vendors its dependencies (meaning
