From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmapshack: 1.23.0 -> 1.24.0
Date: Wed, 30 Dec 2026 08:50:54 +0000
Message-ID: <609340.patch.496f1379f4b7@nixpkgs.nixlore.dev>
In-Reply-To: <609340@nixpkgs.nixlore.dev>
References: <609340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609340/commits/496f1379f4b7780f9e449451559d33033a2f8f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmapshack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
index b160505221c3..4ed9acc49c39 100644
--- a/pkgs/by-name/qm/qmapshack/package.nix
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmapshack";
-  version = "1.23.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "Maproom";
     repo = "qmapshack";
     tag = "V_${finalAttrs.version}";
-    hash = "sha256-l13oKmsifcS27J++eHFVd/AWIIiVde75TFBMyvK5ODk=";
+    hash = "sha256-EyXnG5mHLOcBQw9ySJGzKp4GeQG7raOfcczGm1YdwpU=";
   };
 
   patches = [
