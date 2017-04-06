From: "NWDD" <nwdd+nixos@no.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitkraken: 2.3.1 -> 2.3.2
Date: Thu, 06 Apr 2017 18:22:52 +0000
Message-ID: <24684.patch.926804e4f65f@nixpkgs.nixlore.dev>
In-Reply-To: <24684@nixpkgs.nixlore.dev>
References: <24684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24684/commits/926804e4f65fbd680c2001de6391b446f54aa785
X-GitHub-Login: xNWDD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitkraken/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
index 076a78bd5b6e..9da8da6ee2eb 100644
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -9,11 +9,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "gitkraken-${version}";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchurl {
     url = "https://release.gitkraken.com/linux/v${version}.deb";
-    sha256 = "ddb9eec34232e830646633c43bc9adc61afa0eee79500af29918b62780093b2a";
+    sha256 = "d2a63eeca7af2eddd038b01b219155949dd984d1f5056ee936be510d9354df8e";
   };
 
   libPath = makeLibraryPath [
