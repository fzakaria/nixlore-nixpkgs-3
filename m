From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glab: add caverav to maintainers
Date: Sat, 26 Dec 2026 23:55:48 +0000
Message-ID: <607817.patch.5039d9edf2c1@nixpkgs.nixlore.dev>
In-Reply-To: <607817@nixpkgs.nixlore.dev>
References: <607817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607817/commits/5039d9edf2c138c19bb819aca8569fdb51f8c1eb
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 3cf117077f0c..25ad1be7e7b5 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -92,6 +92,7 @@ buildGo127Module (finalAttrs: {
       luftmensch-luftmensch
       anthonyroussel
       turebentzin
+      caverav
     ];
     mainProgram = "glab";
   };
