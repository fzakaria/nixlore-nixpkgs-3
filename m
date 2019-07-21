From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] utsushi: set pname to utsushi (review feedback)
Date: Sun, 21 Jul 2019 13:29:20 +0000
Message-ID: <65223.patch.32751f368192@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223/commits/32751f36819297894bfbcf448a514ab21cc103fe
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/utsushi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index b300b9f0d2a8..328e8ce45625 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -10,7 +10,7 @@ scanner models. Those are not (yet ?) packaged here.
 */
 
 stdenv.mkDerivation rec {
-  pname = "imagescanv3";
+  pname = "utsushi";
   version = "3.57.0";
 
   src = fetchurl {
