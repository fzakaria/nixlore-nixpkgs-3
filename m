From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] funzzy: add kamadorueda to maintainers
Date: Fri, 18 Dec 2026 03:58:42 +0000
Message-ID: <604052.patch.854bebf86f45@nixpkgs.nixlore.dev>
In-Reply-To: <604052@nixpkgs.nixlore.dev>
References: <604052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604052/commits/854bebf86f451b0805aebaa965f87ff13f7650db
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218035842.nc3b1m9ZcfWZdVdy-TVJltHECHoW0lrjk0gbVAkU2RE@z>

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/fu/funzzy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fu/funzzy/package.nix b/pkgs/by-name/fu/funzzy/package.nix
index 8ac164bc39f2..21e7e7a4d705 100644
--- a/pkgs/by-name/fu/funzzy/package.nix
+++ b/pkgs/by-name/fu/funzzy/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/cristianoliveira/funzzy";
     changelog = "https://github.com/cristianoliveira/funzzy/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     mainProgram = "funzzy";
   };
 })
