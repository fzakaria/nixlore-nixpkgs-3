From: "Jean-Alexandre Peyroux" <m@j4.pe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] correct indent platforms line in default.nix
Date: Tue, 27 Aug 2013 07:36:24 +0000
Message-ID: <869.patch.1ffc963383de@nixpkgs.nixlore.dev>
In-Reply-To: <869@nixpkgs.nixlore.dev>
References: <869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/869/commits/1ffc963383decd422c095b950431dcb5a86bab58
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lbdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lbdb/default.nix b/pkgs/tools/misc/lbdb/default.nix
index 1974935342b7..a09c270c19bf 100644
--- a/pkgs/tools/misc/lbdb/default.nix
+++ b/pkgs/tools/misc/lbdb/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 	meta = {
 		homepage = "http://www.spinnaker.de/lbdb/";
 		license = stdenv.lib.licenses.gpl2;
-      		platforms = stdenv.lib.platforms.all;
+		platforms = stdenv.lib.platforms.all;
 		description = "The Little Brother's Database (lbdb)";
 	};
 }
