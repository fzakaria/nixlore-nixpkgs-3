From: "Maciej Kazulak" <kazulakm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] odpic: fix typo in metadata
Date: Fri, 01 Jun 2018 11:02:01 +0000
Message-ID: <41354.patch.fca22a60789a@nixpkgs.nixlore.dev>
In-Reply-To: <41354@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354/commits/fca22a60789a80edc4bedefc5727d753e14aedd3
X-GitHub-Login: mulderr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/odpic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
index dc7faee93725..229553b95e9e 100644
--- a/pkgs/development/libraries/odpic/default.nix
+++ b/pkgs/development/libraries/odpic/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     description = "Oracle ODPI-C library";
     homepage = "https://oracle.github.io/odpi/";
     maintainers = with maintainers; [ mkazulak ];
-    licence = licenses.asl20;
+    license = licenses.asl20;
     platforms = [ "x86_64-linux" ];
     hydraPlatforms = [];
   };
