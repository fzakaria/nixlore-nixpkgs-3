From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] live555: 2026.12.04 -> 2026.12.22
Date: Wed, 23 Dec 2026 07:24:08 +0000
Message-ID: <606304.patch.c7762d3c692e@nixpkgs.nixlore.dev>
In-Reply-To: <606304@nixpkgs.nixlore.dev>
References: <606304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606304/commits/c7762d3c692ed0080158de6b7f4e234428e14b56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/live555/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
index beda8c546528..b9a9f30aa205 100644
--- a/pkgs/by-name/li/live555/package.nix
+++ b/pkgs/by-name/li/live555/package.nix
@@ -18,7 +18,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "live555";
-  version = "2026.12.04";
+  version = "2026.12.22";
 
   src = fetchurl {
     urls = [
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://download.videolan.org/contrib/live555/live.${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/slackbuildsdirectlinks/live.${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-3jgtEnAHajtcvyeVTZkGCbVJheiH9Bd/cXIGSvqkaIg=";
+    hash = "sha256-ocHzX4lTQMpIi+ivjLhkia2FoXXsJDvdgpX4Bp6F7AA=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
