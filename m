From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perceptualdiff: 1.2 -> 2.1
Date: Thu, 29 Nov 2018 20:53:20 +0000
Message-ID: <51249.patch.11e05c5bdb4b@nixpkgs.nixlore.dev>
In-Reply-To: <51249@nixpkgs.nixlore.dev>
References: <51249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51249/commits/11e05c5bdb4bf85419b7675d1b6826a2cd5929b9
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/perceptualdiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
index c58b88c5f166..4b489a70fffc 100644
--- a/pkgs/tools/graphics/perceptualdiff/default.nix
+++ b/pkgs/tools/graphics/perceptualdiff/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   pname = "perceptualdiff";
   name = "${pname}-${version}";
-  version = "1.2";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "myint";
     repo = pname;
     rev = "v${version}";
-    sha256 = "12sx2alidfba07v281jrvr5dxxsalp263x92lag6r9swj5nbbgn2";
+    sha256 = "176n518xv0pczf1yyz9r5a8zw5r6sh5ym596kmvw30qznp8n4a8j";
   };
 
   nativeBuildInputs = [ cmake ];
