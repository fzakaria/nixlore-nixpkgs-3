From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/fi/fido2-manage/package.nix
Date: Sun, 06 Dec 2026 09:44:17 +0000
Message-ID: <598263.patch.167cf602fc76@nixpkgs.nixlore.dev>
In-Reply-To: <598263@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263/commits/167cf602fc76ef1400ceb3141f3cee30b9674926
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206094417.YdVGP4Ryqz9rzH4oIbTW-Ll1orLh7pNkEPI2bGZTUlg@z>

Co-authored-by: magicquark <198001825+magicquark@users.noreply.github.com>
---
 pkgs/by-name/fi/fido2-manage/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 4e567731b24c..b27855e6ac42 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -138,7 +138,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fido2-manage";
   version = fido2ManSrc.tag;
   __structuredAttrs = true;
-  strictDeps = true;
   src = fido2ManSrc;
   cargoRoot = "token2-piv-gui/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
