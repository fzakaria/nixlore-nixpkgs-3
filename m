From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] codexbar: add Shrub24 to maintainers
Date: Sun, 01 Nov 2026 00:44:56 +0000
Message-ID: <581605.patch.e80c9b782da9@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605/commits/e80c9b782da95f810cc282c35a0b972ea7870caf
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/co/codexbar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index 710e0f83f4b7..0c851b401a85 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -38,6 +38,7 @@ let
     maintainers = with lib.maintainers; [
       Br1ght0ne
       kinnrai
+      Shrub24
     ];
     platforms = lib.platforms.darwin ++ [
       "aarch64-linux"
