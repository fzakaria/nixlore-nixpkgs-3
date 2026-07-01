From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jujutsu: add GraysonTinker as maintainer
Date: Wed, 01 Jul 2026 00:20:54 +0000
Message-ID: <537239.patch.b5e21598384e@nixpkgs.nixlore.dev>
In-Reply-To: <537239@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239/commits/b5e21598384ee1f9e00e1933b96e3409d6f16577
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index c35ab24fef3f..1996317ca8b4 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -110,6 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       thoughtpolice
       emily
       bbigras
+      graysontinker
     ];
     mainProgram = "jj";
   };
