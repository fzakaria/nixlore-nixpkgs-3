From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libsForQt5.kpmcore: 4.0.1 -> 4.1.0
Date: Tue, 07 May 2019 06:15:52 +0000
Message-ID: <61077.patch.ea1e186a6e39@nixpkgs.nixlore.dev>
In-Reply-To: <61077@nixpkgs.nixlore.dev>
References: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077/commits/ea1e186a6e39d5644c318584d203fae0d48d729e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kpmcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
index 3323412cde16..590fb5f7612e 100644
--- a/pkgs/development/libraries/kpmcore/default.nix
+++ b/pkgs/development/libraries/kpmcore/default.nix
@@ -8,11 +8,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "0vfz9pr9n6p9hs3d9cm8yirp9mkw76nhnin55v3bwsb34p549w6p";
+    sha256 = "0jsig7algmab9h0fb09my0axjqzw83zgscamhzl8931lribs6idm";
   };
 
   buildInputs = [
