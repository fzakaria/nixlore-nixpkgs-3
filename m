From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glab: add caverav to maintainers
Date: Sat, 26 Dec 2026 23:55:48 +0000
Message-ID: <607817.patch.1fe744c65214@nixpkgs.nixlore.dev>
In-Reply-To: <607817@nixpkgs.nixlore.dev>
References: <607817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607817/commits/1fe744c65214df37e26010d8e208876dee7f84fb
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 3f6458c0abda..931dfbf62120 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -90,6 +90,7 @@ buildGo127Module (finalAttrs: {
       luftmensch-luftmensch
       anthonyroussel
       turebentzin
+      caverav
     ];
     mainProgram = "glab";
   };
