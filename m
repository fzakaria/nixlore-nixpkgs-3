From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] bitwarden-directory-connector{,-cli}: fix description
Date: Tue, 29 Dec 2026 22:17:29 +0000
Message-ID: <609168.patch.781d40086d52@nixpkgs.nixlore.dev>
In-Reply-To: <609168@nixpkgs.nixlore.dev>
References: <609168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609168/commits/781d40086d52c4aaaa01d3d94d9354777c7f5549
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/bi/bitwarden-directory-connector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 7bcf42f80fad..09a6fec352d1 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -176,7 +176,7 @@ buildNpmPackage (finalAttrs: {
   };
 
   meta = {
-    description = "LDAP connector for Bitwarden";
+    description = "Sync users and groups from LDAP, Entra ID, and other directories to Bitwarden";
     homepage = "https://github.com/bitwarden/directory-connector";
     changelog = "https://github.com/bitwarden/directory-connector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
