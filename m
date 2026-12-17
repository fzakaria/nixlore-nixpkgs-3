From: "samirbgno" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] insomnia: 13.3.1 -> 13.5.0
Date: Thu, 17 Dec 2026 12:08:47 +0000
Message-ID: <603658.patch.a37cb028eb5d@nixpkgs.nixlore.dev>
In-Reply-To: <603658@nixpkgs.nixlore.dev>
References: <603658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603658/commits/a37cb028eb5d683e20cee74ae5ffb977c239422e
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kong/insomnia/releases/tag/core@13.5.0
---
 pkgs/by-name/in/insomnia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index cf6600dce61c..85a85c10d5b1 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -7,18 +7,18 @@
 }:
 let
   pname = "insomnia";
-  version = "13.3.1";
+  version = "13.5.0";
 
   src =
     fetchurl
       {
         aarch64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
-          hash = "sha256-rW5iYPCDFi5h6Hm5nyfWm5NK482/aBfdsoSs2KQwJlA=";
+          hash = "sha256-vxDcjgvVljaTi5Ei/JV2MvdOWohDtvUREByQg8OnMzc=";
         };
         x86_64-linux = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
-          hash = "sha256-zKrbI9XAvi3euBeGXaGn+8NC2epm76m5RD+BCARBJdY=";
+          hash = "sha256-yTYHgv/dCpEpq2ehY2GJ210hQJx9zCQQ7DP8nYZhN8U=";
         };
       }
       .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
