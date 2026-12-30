From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hsetroot: add kamadorueda to maintainers
Date: Wed, 30 Dec 2026 06:41:29 +0000
Message-ID: <609314.patch.f93d81552afb@nixpkgs.nixlore.dev>
In-Reply-To: <609314@nixpkgs.nixlore.dev>
References: <609314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609314/commits/f93d81552afb8b22b21eafd543e2366f1569a736
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/hs/hsetroot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hs/hsetroot/package.nix b/pkgs/by-name/hs/hsetroot/package.nix
index e79034b4436c..5ea3644ca614 100644
--- a/pkgs/by-name/hs/hsetroot/package.nix
+++ b/pkgs/by-name/hs/hsetroot/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Allows you to compose wallpapers ('root pixmaps') for X";
     homepage = "https://github.com/himdel/hsetroot";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "hsetroot";
     platforms = lib.platforms.unix;
   };
