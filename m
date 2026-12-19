From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chainctl: 0.2.423 -> 0.2.433
Date: Sat, 19 Dec 2026 15:45:21 +0000
Message-ID: <604711.patch.bcc85217fe9f@nixpkgs.nixlore.dev>
In-Reply-To: <604711@nixpkgs.nixlore.dev>
References: <604711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604711/commits/bcc85217fe9f7a1237a1e5880b22564e54db5a83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainctl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
index ad529496601b..f734bc407fd3 100644
--- a/pkgs/by-name/ch/chainctl/package.nix
+++ b/pkgs/by-name/ch/chainctl/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chainctl";
-  version = "0.2.423";
+  version = "0.2.433";
 
   # Upstream installer: https://edu.chainguard.dev/chainguard/chainctl-usage/how-to-install-chainctl/
   src =
@@ -57,19 +57,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       {
         x86_64-linux = fetchurl {
           url = "${base}/chainctl_linux_x86_64";
-          hash = "sha256-/Q1V+xxvaKQJLlzLmhkZNz7kvflph5+LpX6jz7loA8M=";
+          hash = "sha256-7AvG6iLvlTQIGzgtQ80i+lBUqnHsLd9APltlNBKg/B8=";
         };
         aarch64-linux = fetchurl {
           url = "${base}/chainctl_linux_arm64";
-          hash = "sha256-rm5LSB3RoU/qMQ5nyrDLMpyEo/xkQuoD84Fd8ETpOHg=";
+          hash = "sha256-/mLtXhBaZEK715jDCou2wHFjAkLlVrOEwL+QkMoUP0s=";
         };
         x86_64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_x86_64";
-          hash = "sha256-jXtiB6FtSK7cRsS9xZ6pLILQwKabJm5EzzqfbbktkoA=";
+          hash = "sha256-DUUoOACix1+oBzPM0OxCtaIaVilTu0YDWMEM0d7+DXU=";
         };
         aarch64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_arm64";
-          hash = "sha256-opdYdwQamKzJ/3as/1r2+Djf5ZTaBveP16ZX0vcM1CA=";
+          hash = "sha256-/iZRFKKQMO/rNPXoht8cmE1UF04/RBlVdBn/+8cUgVA=";
         };
       };
 
