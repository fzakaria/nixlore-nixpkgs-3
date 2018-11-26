From: "Alexey Muranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-toshiba-estudio: fix homepage
Date: Mon, 26 Nov 2018 21:26:28 +0000
Message-ID: <51086.patch.7725d9de4221@nixpkgs.nixlore.dev>
In-Reply-To: <51086@nixpkgs.nixlore.dev>
References: <51086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51086/commits/7725d9de4221191dbee89c7a6d5f85a415e0764b
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide an URL that works.
---
 pkgs/misc/cups/drivers/estudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
index aca668add374..83093da9c0aa 100644
--- a/pkgs/misc/cups/drivers/estudio/default.nix
+++ b/pkgs/misc/cups/drivers/estudio/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
       TOSHIBA e-STUDIO6540C, TOSHIBA e-STUDIO6550C, TOSHIBA e-STUDIO6560C,
       TOSHIBA e-STUDIO6570C and TOSHIBA e-STUDIO7506AC.
     '';
-    homepage = https://www.toshiba-business.com.au/support/drivers;
+    homepage = http://business.toshiba.com/support/downloads/index.html;
     license = licenses.unfree;
     maintainers = [ maintainers.jpotier ];
   };
