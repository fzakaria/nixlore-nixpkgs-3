From: "Rommel Martinez" <ebzzry@ebzzry.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pell: 0.0.2 -> 0.0.3
Date: Thu, 21 Dec 2017 01:43:35 +0000
Message-ID: <32918.patch.26285381a201@nixpkgs.nixlore.dev>
In-Reply-To: <32918@nixpkgs.nixlore.dev>
References: <32918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32918/commits/26285381a2019831afc23b6f6d0e5cb0dad8e866
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pell/default.nix b/pkgs/applications/misc/pell/default.nix
index ad2ab147340e..ba3e63fd2f6a 100644
--- a/pkgs/applications/misc/pell/default.nix
+++ b/pkgs/applications/misc/pell/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "pell";
-  version = "0.0.2";
+  version = "0.0.3";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     owner = "ebzzry";
     repo = pname;
-    rev = "ec14de0a9b666433954184167bf3b82cf21193f8";
-    sha256 = "0r2gbb4l9rr5x99m62zicknsp1gf9fr124xpyd8ak9izr5hvskn9";
+    rev = "c25ddd257dd1d1481df5ccac0f99f6bee1ee1ebb";
+    sha256 = "0fharadbf63mgpmafs8d4k9h83jj9naxldp240xnc5gkna32a07y";
   };
 
   installPhase = ''
