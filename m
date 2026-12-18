From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.12.7-8827.gfddcef3 -> 2026.12.17-8890.g430a9f0
Date: Fri, 18 Dec 2026 04:04:51 +0000
Message-ID: <604055.patch.4b2943218f73@nixpkgs.nixlore.dev>
In-Reply-To: <604055@nixpkgs.nixlore.dev>
References: <604055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604055/commits/4b2943218f73c1ab13cb9945d30621f505aced89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index d19c1e3b46c5..7852bd399092 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.12.7-8827.gfddcef3";
+  version = "2026.12.17-8890.g430a9f0";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CJg2Pyah3PY6bMMC9K2aNQFC6Ej5gkaXb8kWHs5GO9E=";
+    hash = "sha256-Th2fvIlNkm6lDaN9ZCHwOEo0rfJrPeerqMb8jmxr2Jc=";
   };
 
   patches = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-VJVJlgdKWvXey/vIpi0NSBHcFkfj1fF93rDFDPyED08=";
+    hash = "sha256-Pu3fB7sgzKXhH6ePbdd5BqUr+oUFsN8AP5PVVHZXy5Y=";
     pnpm = pnpm_12;
   };
 
