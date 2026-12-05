From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] sequoia-wot: add meta.changelog
Date: Sat, 05 Dec 2026 22:12:46 +0000
Message-ID: <598119.patch.352c91cdc11f@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/352c91cdc11f643d374465fcd34b7b379f9b39f3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 90cb38dd9a0b..8e4ac9a33242 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -116,6 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Rust CLI tool for authenticating bindings and exploring a web of trust";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-wot";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-wot/-/blob/${finalAttrs.src.tag}/lib/NEWS";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       doronbehar
