From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: 8.5.0 -> 8.6.0
Date: Thu, 17 Dec 2026 02:49:07 +0000
Message-ID: <603490.patch.9f9f71d7de62@nixpkgs.nixlore.dev>
In-Reply-To: <603490@nixpkgs.nixlore.dev>
References: <603490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603490/commits/9f9f71d7de62704e2a0ab000feec28b0d28209f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grass/package.nix b/pkgs/by-name/gr/grass/package.nix
index 6267713cb824..a854069dd1e6 100644
--- a/pkgs/by-name/gr/grass/package.nix
+++ b/pkgs/by-name/gr/grass/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grass";
-  version = "8.5.0";
+  version = "8.6.0";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "grass";
     rev = finalAttrs.version;
-    hash = "sha256-rQnJrL4ol5yb/egxlpzzyS3JovNq/irIhmJoxZI8uSg=";
+    hash = "sha256-Pd0nC3JzROnpcc0vtP0+ILWJ6eoSDsPbJYFdRdxqk6w=";
   };
 
   nativeBuildInputs = [
