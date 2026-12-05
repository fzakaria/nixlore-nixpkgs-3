From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] sequoia-chameleon-gnupg: add meta.changelog
Date: Sat, 05 Dec 2026 22:12:55 +0000
Message-ID: <598119.patch.e90f173bdd3a@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/e90f173bdd3ab4b5ae103169452170477164a43b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 6e5563075a5d..d9118791ac06 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -91,6 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Sequoia's reimplementation of the GnuPG interface";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg/-/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "gpg-sq";
