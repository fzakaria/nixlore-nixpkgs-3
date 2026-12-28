From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add myself to maintainer list
Date: Mon, 28 Dec 2026 11:42:48 +0000
Message-ID: <608431.patch.0d35d195e467@nixpkgs.nixlore.dev>
In-Reply-To: <608431@nixpkgs.nixlore.dev>
References: <608431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608431/commits/0d35d195e467e5d9fa02f8668c64bb6cc2391f6c
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lychee/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index d911d8f09382..1a1022018e2d 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -102,6 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       totoroot
       tuxinaut
+      thomas-zahner
     ];
     mainProgram = "lychee";
   };
