From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] feather-tk: 0.21.0 -> 0.22.0
Date: Tue, 29 Dec 2026 18:24:59 +0000
Message-ID: <609049.patch.0d2fd35d6904@nixpkgs.nixlore.dev>
In-Reply-To: <609049@nixpkgs.nixlore.dev>
References: <609049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609049/commits/0d2fd35d690488afc79cee24b61381edd4252ee8
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 1bbba5c42627..a481b1eaf166 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feather-tk";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "feather-tk";
     tag = finalAttrs.version;
-    hash = "sha256-OwRFzfbs8pG0i0E3aAc6SddMpOUCfS9wJJE0Ilj0lD8=";
+    hash = "sha256-9an38PojEQr+SCDoUos8uWe2C9WvVFdIuAquBV7zicw=";
   };
 
   nativeBuildInputs = [
