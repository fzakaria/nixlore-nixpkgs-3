From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] md4c: add Holiu618 to maintainer
Date: Thu, 31 Dec 2026 16:55:19 +0000
Message-ID: <609899.patch.f80fa034be97@nixpkgs.nixlore.dev>
In-Reply-To: <609899@nixpkgs.nixlore.dev>
References: <609899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609899/commits/f80fa034be974722b2b0dfca55fe6efa9cff8036
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md4c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/md4c/package.nix b/pkgs/by-name/md/md4c/package.nix
index cb0e0074adc0..fc9a0856058c 100644
--- a/pkgs/by-name/md/md4c/package.nix
+++ b/pkgs/by-name/md/md4c/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://github.com/mity/md4c/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Holiu618 ];
     mainProgram = "md2html";
     platforms = lib.platforms.all;
   };
