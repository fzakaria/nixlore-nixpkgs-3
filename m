From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 6.0.7 -> 6.0.8
Date: Wed, 31 Aug 2016 14:05:51 +0000
Message-ID: <18161.patch.6eaad23263b6@nixpkgs.nixlore.dev>
In-Reply-To: <18161@nixpkgs.nixlore.dev>
References: <18161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18161/commits/6eaad23263b68c26b393dca77f364ac36f54a55c
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/groonga/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index e1e6dacfe984..7025ddbc12bf 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -7,11 +7,11 @@
 stdenv.mkDerivation rec {
 
   name    = "groonga-${version}";
-  version = "6.0.7";
+  version = "6.0.8";
 
   src = fetchurl {
-    url    = "http://packages.groonga.org/source/groonga/groonga-6.0.7.tar.gz";
-    sha256 = "19vpjjq3mqaqy9idlmqg2agrz9dc48a9id8j7nx158pkwjvpj7jf";
+    url    = "http://packages.groonga.org/source/groonga/${name}.tar.gz";
+    sha256 = "05mp6zkavxj87nbx0jr48rpjjcf7fzdczxa93sxp4zq2dsnn5s5r";
   };
 
   buildInputs = with stdenv.lib; [ pkgconfig mecab kytea libedit ] ++
