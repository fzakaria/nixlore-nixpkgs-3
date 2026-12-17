From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dcm2niix: add myself as maintainer
Date: Thu, 17 Dec 2026 19:07:35 +0000
Message-ID: <603890.patch.82afae735771@nixpkgs.nixlore.dev>
In-Reply-To: <603890@nixpkgs.nixlore.dev>
References: <603890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603890/commits/82afae735771bcaf2da843e149e721100c9f4a98
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcm2niix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
index eb9f2933bd1f..e5e30ab0dc63 100644
--- a/pkgs/by-name/dc/dcm2niix/package.nix
+++ b/pkgs/by-name/dc/dcm2niix/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       ashgillman
+      bcdarwin
       rbreslow
     ];
     platforms = lib.platforms.all;
