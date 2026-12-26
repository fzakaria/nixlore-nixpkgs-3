From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nominatim: fix build
Date: Sat, 26 Dec 2026 09:35:14 +0000
Message-ID: <607564.patch.ec1ad2801497@nixpkgs.nixlore.dev>
In-Reply-To: <607564@nixpkgs.nixlore.dev>
References: <607564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607564/commits/ec1ad2801497abfa6e3ed422dda8fb6ef376446b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/no/nominatim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
index d6e28a71a8fd..bd7f169ba271 100644
--- a/pkgs/by-name/no/nominatim/package.nix
+++ b/pkgs/by-name/no/nominatim/package.nix
@@ -20,7 +20,7 @@ let
   };
 in
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "nominatim";
+  pname = "nominatim-db";
   version = "5.3.3";
   pyproject = true;
 
