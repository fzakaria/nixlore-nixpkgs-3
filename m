From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chainctl: 0.2.433 -> 0.2.438
Date: Fri, 01 Jan 2027 00:00:52 +0000
Message-ID: <609983.patch.02da2fecd621@nixpkgs.nixlore.dev>
In-Reply-To: <609983@nixpkgs.nixlore.dev>
References: <609983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609983/commits/02da2fecd621d327644bd76f1379a96eec5ebdb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainctl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
index f734bc407fd3..6bcb3f2893cc 100644
--- a/pkgs/by-name/ch/chainctl/package.nix
+++ b/pkgs/by-name/ch/chainctl/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chainctl";
-  version = "0.2.433";
+  version = "0.2.438";
 
   # Upstream installer: https://edu.chainguard.dev/chainguard/chainctl-usage/how-to-install-chainctl/
   src =
@@ -57,19 +57,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       {
         x86_64-linux = fetchurl {
           url = "${base}/chainctl_linux_x86_64";
-          hash = "sha256-7AvG6iLvlTQIGzgtQ80i+lBUqnHsLd9APltlNBKg/B8=";
+          hash = "sha256-pUfl0dyDB26dkjxyWI4sKIfQk6tYjFprR9o5dCXzDmM=";
         };
         aarch64-linux = fetchurl {
           url = "${base}/chainctl_linux_arm64";
-          hash = "sha256-/mLtXhBaZEK715jDCou2wHFjAkLlVrOEwL+QkMoUP0s=";
+          hash = "sha256-alI9nJr3xTbEg2qw4Qiytr0d2N+MeLoeW1va6vH++3I=";
         };
         x86_64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_x86_64";
-          hash = "sha256-DUUoOACix1+oBzPM0OxCtaIaVilTu0YDWMEM0d7+DXU=";
+          hash = "sha256-zx0A+AryLpayAMn45dE/1IpjH94yvokgbphtM6h2zeA=";
         };
         aarch64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_arm64";
-          hash = "sha256-/iZRFKKQMO/rNPXoht8cmE1UF04/RBlVdBn/+8cUgVA=";
+          hash = "sha256-v+IxtsMKAP6u6YgFqSNZ0DFHOtcXh/bUBAI57rPHViw=";
         };
       };
 
