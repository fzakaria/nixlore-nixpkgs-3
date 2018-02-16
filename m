From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix tab
Date: Fri, 16 Feb 2018 15:41:07 +0000
Message-ID: <35045.patch.fed67dcbf95d@nixpkgs.nixlore.dev>
In-Reply-To: <35045@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045/commits/fed67dcbf95dde58c377deb28b003de7a5b0a23c
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/idsk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
index 409d9dd8485e..042367693266 100644
--- a/pkgs/tools/filesystems/idsk/default.nix
+++ b/pkgs/tools/filesystems/idsk/default.nix
@@ -26,5 +26,5 @@ stdenv.mkDerivation rec {
 	installPhase = ''
 		mkdir -p $out/bin
 		cp iDSK $out/bin
-	'';
+		'';
 }
