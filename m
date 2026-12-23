From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lact: add keenanweaver to maintainers
Date: Wed, 23 Dec 2026 19:21:38 +0000
Message-ID: <606584.patch.7f45cfc97467@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/7f45cfc97467255dc38ec92923f59b0e825fd9fa
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 36213e2c71e5..7618efd2343f 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -128,6 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       atemu
       cything
       johnrtitor
+      keenanweaver
     ];
     platforms = lib.platforms.linux;
     mainProgram = "lact";
