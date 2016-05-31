From: "David Craven" <david@craven.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update cargo head
Date: Tue, 31 May 2016 19:03:26 +0000
Message-ID: <15875.patch.895db6daf369@nixpkgs.nixlore.dev>
In-Reply-To: <15875@nixpkgs.nixlore.dev>
References: <15875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15875/commits/895db6daf369ab88c4ec626df905c7c74d0d33d9
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cargo/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cargo/head.nix b/pkgs/development/tools/build-managers/cargo/head.nix
index 570e96eedebd..475e2ab962c8 100644
--- a/pkgs/development/tools/build-managers/cargo/head.nix
+++ b/pkgs/development/tools/build-managers/cargo/head.nix
@@ -14,11 +14,11 @@ buildRustPackage rec {
   # Needs to use fetchgit instead of fetchFromGitHub to fetch submodules
   src = fetchgit {
     url = "git://github.com/rust-lang/cargo";
-    rev = "132b82d75f607dcb1116b8d44fe60f202f1eb110";
-    sha256 = "0kx2m0p45zr0ils2ax19sr32cibjppgwj8xvsgrfvzvlnc540xpl";
+    rev = "7d79da08238e3d47e0bc4406155bdcc45ccb8c82";
+    sha256 = "190qdii53s4vk940yzs2iizhfs22y2v8bzw051bl6bk9bs3y4fdd";
   };
 
-  depsSha256 = "19d2fl5p92108a0yjpix0qxdc23jy122xc87k69hk0pwwxa92l3a";
+  depsSha256 = "1xbb33aqnf5yyws6gjys9w8kznbh9rh6hw8mpg1hhq1ahipc2j1f";
 
   buildInputs = [ file curl pkgconfig python openssl cmake zlib makeWrapper ];
 
