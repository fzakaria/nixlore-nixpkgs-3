From: "joel" <joel.edwardson1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprwhspr-rs: add joeledwardson to maintainers
Date: Fri, 18 Dec 2026 13:19:19 +0000
Message-ID: <604211.patch.6aadea8e4e39@nixpkgs.nixlore.dev>
In-Reply-To: <604211@nixpkgs.nixlore.dev>
References: <604211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604211/commits/6aadea8e4e39869e01f702013034bef75efdd563
X-GitHub-Login: joeledwardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
index 239c9fd3f2ee..405a73f94203 100644
--- a/pkgs/by-name/hy/hyprwhspr-rs/package.nix
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -65,6 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "hyprwhspr-rs";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ joeledwardson ];
   };
 })
