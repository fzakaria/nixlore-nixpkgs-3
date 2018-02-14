From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] godot_headers: provide a better version string
Date: Wed, 14 Feb 2018 17:45:34 +0000
Message-ID: <34971.patch.2b96b03333e8@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971/commits/2b96b03333e8d1c78c9ecd96df3182bd9c0b991d
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/godot_headers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/godot_headers/default.nix b/pkgs/development/libraries/godot_headers/default.nix
index aa29d2788fef..c60fbdd3acc0 100644
--- a/pkgs/development/libraries/godot_headers/default.nix
+++ b/pkgs/development/libraries/godot_headers/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchFromGitHub }:
 stdenv.mkDerivation rec {
   name = "godot_headers";
-  version = "51bca3bf5d917341f3e15076c5a9191f8a5118ae";
+  version = "2018-02-09";
   src = fetchFromGitHub {
     owner = "GodotNativeTools";
     repo = "godot_headers";
-    rev = version;
+    rev = "51bca3bf5d917341f3e15076c5a9191f8a5118ae";
     sha256 = "0z562pqm8y8wldmfiya72cvwwpvcfznpl0wypagw50v0f41ilywh";
   };
   buildPhase = "true";
