From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwallpaper: 0.7.6 -> 0.7.7
Date: Fri, 01 Jan 2027 18:37:13 +0000
Message-ID: <610240.patch.2acd4e989f5d@nixpkgs.nixlore.dev>
In-Reply-To: <610240@nixpkgs.nixlore.dev>
References: <610240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610240/commits/2acd4e989f5db18c37c9e4c73238907df24295f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwallpaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwallpaper/package.nix b/pkgs/by-name/xw/xwallpaper/package.nix
index dbd0f710e5a9..555da72f06ef 100644
--- a/pkgs/by-name/xw/xwallpaper/package.nix
+++ b/pkgs/by-name/xw/xwallpaper/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwallpaper";
-  version = "0.7.6";
+  version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "stoeckmann";
     repo = "xwallpaper";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8VRQFH00yXplvhCqBuMGrwvOB7bJhfe50Ii6h8kvDMM=";
+    sha256 = "sha256-rTSLgJ2tu8p+POa3wsU+qnA2kBk2oGGkfZCtJArxLLw=";
   };
 
   nativeBuildInputs = [
