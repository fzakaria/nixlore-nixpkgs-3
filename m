From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ludusavi: add keenanweaver to maintainers
Date: Wed, 30 Dec 2026 18:03:56 +0000
Message-ID: <609515.patch.d38e6e59d880@nixpkgs.nixlore.dev>
In-Reply-To: <609515@nixpkgs.nixlore.dev>
References: <609515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609515/commits/d38e6e59d880a76c946898ea70a793d66410a24f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 957237975bc9..7a0fa3854d43 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -107,6 +107,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pasqui23
       megheaiulian
+      keenanweaver
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "ludusavi";
