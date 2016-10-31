From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vapoursynth: 33.1 -> 35
Date: Mon, 31 Oct 2016 22:17:20 +0000
Message-ID: <20031.patch.4edef3d229ad@nixpkgs.nixlore.dev>
In-Reply-To: <20031@nixpkgs.nixlore.dev>
References: <20031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20031/commits/4edef3d229ad83eae4c85221f023ff68e94fb7ee
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vapoursynth/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index 12cba8decc76..cfa2c3fa1f26 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   name = "vapoursynth-${version}";
-  version = "R33.1";
+  version = "R35";
 
   src = fetchFromGitHub {
     owner = "vapoursynth";
     repo  = "vapoursynth";
-    rev    = "0d69d29abb3c4ba9e806958bf9c539bd6eff6852";
-    sha256 = "1dbz81vgqfsb306d7891p8y25y7632y32ii3l64shr0jsq64vgsm";
+    rev    = "dcab1529d445776a5575859aea655e613c23c8bc";
+    sha256 = "0nhpqws91b19lql2alc5pxgzfgh1wjrws0kyvir41jhfxhhjaqpi";
   };
 
   buildInputs = [
