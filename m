From: "Roman Volosatovs" <roman@thethingsnetwork.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] go: 1.11.10 -> 1.11.11
Date: Mon, 26 Aug 2019 08:48:31 +0000
Message-ID: <67485.patch.98c0b9305dbd@nixpkgs.nixlore.dev>
In-Reply-To: <67485@nixpkgs.nixlore.dev>
References: <67485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67485/commits/98c0b9305dbd12686cc34b5ba67886d83436220a
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.11.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
index 045e5fa246b6..cb44729d152d 100644
--- a/pkgs/development/compilers/go/1.11.nix
+++ b/pkgs/development/compilers/go/1.11.nix
@@ -29,11 +29,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.11.10";
+  version = "1.11.11";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "06rw962xigbrxblp942jbh7k133blpxg2xfrxi32qdhxkmmfj9yz";
+    sha256 = "130g5lhg4h5xwa6chvxfi80nvdx8qb26xfbamzgyc8i5xwrprzqz";
   };
 
   # perl is used for testing go vet
