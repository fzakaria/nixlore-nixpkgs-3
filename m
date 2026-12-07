From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chawan: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:04 +0000
Message-ID: <598950.patch.1bca076a025a@nixpkgs.nixlore.dev>
In-Reply-To: <598950@nixpkgs.nixlore.dev>
References: <598950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598950/commits/1bca076a025ae362ee517e882f24507e34ef7284
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/ch/chawan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index a1be427558da..4fae3ddfea14 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.sr.ht/~bptato/chawan/refs/v${finalAttrs.version}";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "cha";
   };
 })
