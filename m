From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Fix slic3r.meta. (M)
Date: Wed, 12 Jun 2013 20:09:35 +0000
Message-ID: <614.patch.e4f1f12c117b@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614/commits/e4f1f12c117b67b1ccab0eeae2ccd3967ef1f25a
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/slic3r/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index 0a74946ab57b..1f0247f9cb63 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -42,9 +42,9 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://www.linux-france.org/prj/imapsync/";
-    description = "Mail folder synchronizer between IMAP servers";
-    license = "GPLv2+";
+    homepage = "http://slic3r.org";
+    description = "G-code generator for 3D printers";
+    license = "AGPLv3";
     maintainers = with stdenv.lib.maintainers; [ the-kenny ];
   };
 }
