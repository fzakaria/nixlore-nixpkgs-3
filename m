From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] meguca: 2018-05-25 -> 2018-05-26
Date: Wed, 25 Apr 2018 13:18:43 +0000
Message-ID: <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482/commits/6ba3b2f962defb1aaad419b590069aea2be855c7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/meguca/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
index 30e0433ae865..bfe21543555d 100644
--- a/pkgs/servers/meguca/default.nix
+++ b/pkgs/servers/meguca/default.nix
@@ -3,8 +3,8 @@
 
 buildGoPackage rec {
   name = "meguca-unstable-${version}";
-  version = "2018-05-25";
-  rev = "a97b2e9c875ecc9752a53b0ea8c8122c3966073e";
+  version = "2018-05-26";
+  rev = "9f3d902fb899dbc874c1a91298d86fda7da59b1e";
   goPackagePath = "github.com/bakape/meguca";
   goDeps = ./server_deps.nix;
   enableParallelBuilding = true;
@@ -14,7 +14,7 @@ buildGoPackage rec {
   src = fetchgit {
     inherit rev;
     url = "https://github.com/bakape/meguca";
-    sha256 = "01y9cm1pcihq1ghf0fvqnkg75dbybrn5hjyi3x4ccqmyzsvylbsg";
+    sha256 = "0qblllf23pxcwi5fhaq8xc77iawll7v7xpk2mf9ngks3h8p7gddq";
     fetchSubmodules = true;
   };
 
