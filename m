From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecdsautils: updated source to new location
Date: Wed, 09 Jan 2019 21:21:36 +0000
Message-ID: <53711.patch.ff01f0ae1966@nixpkgs.nixlore.dev>
In-Reply-To: <53711@nixpkgs.nixlore.dev>
References: <53711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53711/commits/ff01f0ae19661bf36fca67cf637895eed49061bc
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ecdsautils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ecdsautils/default.nix b/pkgs/tools/security/ecdsautils/default.nix
index 2766c2c07a4f..48a713287b8b 100644
--- a/pkgs/tools/security/ecdsautils/default.nix
+++ b/pkgs/tools/security/ecdsautils/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   name = "ecdsautils-${version}";
 
   src = pkgs.fetchFromGitHub {
-    owner = "tcatm";
+    owner = "freifunk-gluon";
     repo = "ecdsautils";
     rev = "07538893fb6c2a9539678c45f9dbbf1e4f222b46";
     sha256 = "18sr8x3qiw8s9l5pfi7r9i3ayplz4jqdml75ga9y933vj7vs0k4d";
