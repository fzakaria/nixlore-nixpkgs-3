From: "devmobasa" <4170275+devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wayscriber: add devmobasa and PerchunPak to maintainers
Date: Tue, 03 Nov 2026 18:29:45 +0000
Message-ID: <582779.patch.36ed04357249@nixpkgs.nixlore.dev>
In-Reply-To: <582779@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779/commits/36ed043572490bc022c35caba731c0fff2d431c4
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devmobasa is the upstream maintainer, and PerchunPak requested to be
added to maintain the package alongside a planned home-manager module.
---
 pkgs/by-name/wa/wayscriber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index 4aa16afe16b8..e37a23c8cd9c 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -92,6 +92,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       leiserfg
+      devmobasa
+      PerchunPak
     ];
     mainProgram = "wayscriber";
     platforms = lib.platforms.linux;
