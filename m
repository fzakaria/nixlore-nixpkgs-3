From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tlrender: 0.29.0 -> 0.30.0
Date: Tue, 29 Dec 2026 18:24:58 +0000
Message-ID: <609049.patch.65411bfe21e4@nixpkgs.nixlore.dev>
In-Reply-To: <609049@nixpkgs.nixlore.dev>
References: <609049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609049/commits/65411bfe21e4833ffa661c72009e30cdae28a38b
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlrender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 2957a4aeabb3..2c4009b3b2b0 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -52,13 +52,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlrender";
-  version = "0.29.0";
+  version = "0.30.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "tlRender";
     tag = finalAttrs.version;
-    hash = "sha256-nnYTQZCoH4N/k7HCWZ3ilAg6p9xticVpm4iylgc+Wog=";
+    hash = "sha256-H59BdA0UpaM/MSGXdeWreeDYWFj0Pz+Dzh2x90IcDXs=";
   };
 
   nativeBuildInputs = [
