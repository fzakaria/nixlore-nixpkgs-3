From: "Domen Kozar" <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade bacula
Date: Thu, 21 Feb 2013 20:23:25 +0000
Message-ID: <330.patch.207443b1849e@nixpkgs.nixlore.dev>
In-Reply-To: <330@nixpkgs.nixlore.dev>
References: <330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330/commits/207443b1849e7b1ce65059d2fdad81db04cc75d8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/bacula/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/bacula/default.nix b/pkgs/tools/backup/bacula/default.nix
index c6ad08768231..f0a6ade8444b 100644
--- a/pkgs/tools/backup/bacula/default.nix
+++ b/pkgs/tools/backup/bacula/default.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation {
   name = "bacula-5.0.3";
 
   src = fetchurl {
-    url = mirror://sourceforge/bacula/bacula-5.0.3.tar.gz;
-    sha256 = "1d7x6jw5x9ljbdxvcc8k635lsxcbxw9kzjyxf6l4zsdv3275j1cr";
+    url = mirror://sourceforge/bacula/bacula-5.2.13.tar.gz;
+    sha256 = "1n3sc0kd7r0afpyi708y3md0a24rbldnfcdz0syqj600pxcd9gm4";
   };
 
   buildInputs = [ sqlite zlib acl ncurses openssl readline ];
