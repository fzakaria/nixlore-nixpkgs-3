From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] sequoia-wot: add meta.changelog
Date: Sat, 05 Dec 2026 22:12:44 +0000
Message-ID: <598119.patch.c181b588dbd8@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/c181b588dbd8e1f7b3b849afbe68480073fc8331
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 449a8fedb8de..418ae203ee57 100644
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
