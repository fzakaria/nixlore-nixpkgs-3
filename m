From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] djv: 3.8.0 -> 3.8.1
Date: Tue, 29 Dec 2026 18:25:00 +0000
Message-ID: <609049.patch.cbec9a9286ad@nixpkgs.nixlore.dev>
In-Reply-To: <609049@nixpkgs.nixlore.dev>
References: <609049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609049/commits/cbec9a9286ada9b89b16579beaf7af2c5c21ffb6
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index 873afcd6c1db..d5ea930eaa73 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "djv";
-  version = "3.8.0";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "djv";
     tag = finalAttrs.version;
-    hash = "sha256-7yzt+d361SQhhgFdLs+G3xeeKlqA4HNAi3k0g0vuhBY=";
+    hash = "sha256-hmOpnsGa9A5xwViQPNwSZtWeVOLNCjB6tBHsg0rL42Q=";
   };
 
   postPatch = ''
