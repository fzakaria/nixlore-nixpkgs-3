From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client: 2.5.4.11654 -> 2.6.0.13018
Date: Thu, 28 Nov 2019 18:44:18 +0000
Message-ID: <74521.patch.12aa8e1ce9f1@nixpkgs.nixlore.dev>
In-Reply-To: <74521@nixpkgs.nixlore.dev>
References: <74521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74521/commits/12aa8e1ce9f1434527a8f162546bc65bc620de28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owncloud-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index c674956066ac..3bc154561b6b 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation rec {
   pname = "owncloud-client";
-  version = "2.5.4.11654";
+  version = "2.6.0.13018";
 
   src = fetchurl {
     url = "https://download.owncloud.com/desktop/stable/owncloudclient-${version}.tar.xz";
-    sha256 = "0gsnry0786crbnpgg3f1vcqw6mwbz6svhm6mw3767qi4lb33jm31";
+    sha256 = "0dhz4wmpda32qyghjihqnwhrslk0yxhgny2dqbyi5b6gpj3353p7";
   };
 
   nativeBuildInputs = [ pkgconfig cmake ];
