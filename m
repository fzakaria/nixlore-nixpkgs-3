From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/fi/fido2-manage/package.nix
Date: Sun, 06 Dec 2026 09:44:18 +0000
Message-ID: <598263.patch.4c5c5bb048ca@nixpkgs.nixlore.dev>
In-Reply-To: <598263@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263/commits/4c5c5bb048cab12927cb1c3067a4d59fcbde8d04
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: magicquark <198001825+magicquark@users.noreply.github.com>
---
 pkgs/by-name/fi/fido2-manage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index b27855e6ac42..55206ae32465 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -216,7 +216,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       $out/share/icons/hicolor/256x256/apps/token2-key-manager.png
   '';
   meta = {
-    description = "An open-source FIDO2 key management tool (additionally with a GUI and OTP and PIV features) under different platforms";
+    description = "Open-source FIDO2 key management tool (additionally with a GUI and OTP and PIV features) under different platforms";
     homepage = "https://github.com/token2/fido2-manage";
     changelog = "https://github.com/token2/fido2-manage/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
