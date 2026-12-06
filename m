From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/fi/fido2-manage/package.nix
Date: Sun, 06 Dec 2026 09:44:19 +0000
Message-ID: <598263.patch.aef45fe0a19a@nixpkgs.nixlore.dev>
In-Reply-To: <598263@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263/commits/aef45fe0a19aaadd8fa6cd8740377469f6910044
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: magicquark <198001825+magicquark@users.noreply.github.com>
---
 pkgs/by-name/fi/fido2-manage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 55206ae32465..f64dc230273a 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -77,7 +77,7 @@ let
     # possible redefinition of _FORTIFY_SOURCE (same workaround as nixpkgs' libfido2)
     hardeningDisable = [ "fortify3" ];
     meta = {
-      description = "libfido2 with Token2 CCID-tunnel patches (statically linked into fido2-manage)";
+      description = "Libfido2 with Token2 CCID-tunnel patches (statically linked into fido2-manage)";
       homepage = "https://github.com/Yubico/libfido2";
       license = lib.licenses.bsd2;
       platforms = lib.platforms.unix;
