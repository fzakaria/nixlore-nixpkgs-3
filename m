From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] account-utils: link changelog to NEWS
Date: Thu, 24 Dec 2026 15:55:25 +0000
Message-ID: <606960.patch.c27e6094c7ac@nixpkgs.nixlore.dev>
In-Reply-To: <606960@nixpkgs.nixlore.dev>
References: <606960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606960/commits/c27e6094c7ac419ed08d693421c25f8d57381766
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/account-utils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
index 1d230bfacd9e..fcd14092bcae 100644
--- a/pkgs/by-name/ac/account-utils/package.nix
+++ b/pkgs/by-name/ac/account-utils/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Services, utilities and PAM modules, which allow authentication and account management on systems with the NoNewPrivs flag set (no setuid/setgid binaries)";
     homepage = "https://github.com/thkukuk/account-utils";
-    changelog = "https://github.com/thkukuk/account-utils/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/thkukuk/account-utils/blob/${finalAttrs.src.tag}/NEWS";
     license =
       with lib.licenses;
       AND [
