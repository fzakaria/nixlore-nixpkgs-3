From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud: update to 1.7.1
Date: Mon, 02 Feb 2015 17:29:27 +0000
Message-ID: <6106.patch.7ed1435aa9f9@nixpkgs.nixlore.dev>
In-Reply-To: <6106@nixpkgs.nixlore.dev>
References: <6106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6106/commits/7ed1435aa9f919e86c8a525ccb0f8c4a629dd727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owncloud-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index 7c04abebb54c..5841fe7c512e 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation rec {
   name = "owncloud-client" + "-" + version;
 
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchurl {
     url = "https://download.owncloud.com/desktop/stable/mirall-${version}.tar.bz2";
-    sha256 = "b1cb0612e5022de263dc4c6309eba8207d694a40a80dae6762b4a56fa8d4d944";
+    sha256 = "0n9gv97jqval7xjyix2lkywvmvvfv052s0bd1i8kybdl9rwca6yf";
   };
 
   buildInputs =
