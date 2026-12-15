From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neothesia: add iedame to maintainers
Date: Tue, 15 Dec 2026 11:19:12 +0000
Message-ID: <602727.patch.a8d6ac22afb9@nixpkgs.nixlore.dev>
In-Reply-To: <602727@nixpkgs.nixlore.dev>
References: <602727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602727/commits/a8d6ac22afb9e53071486defd895f14af0f818dd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/neothesia/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index cfe01f737e8d..79ff7c14871f 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "neothesia";
     maintainers = [
+      lib.maintainers.iedame
       lib.maintainers.naxdy
     ];
   };
