From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/80] cook-cli: remove myself from maintainers
Date: Wed, 16 Dec 2026 21:30:17 +0000
Message-ID: <603416.patch.45108b119c46@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/45108b119c46b82362865b105e4fd0c55f72bb48
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer using it myself and can't test it
as well because of that.
Thanks to my co-maintainers for the experience of
maintaining my first package in nixpkgs!
---
 pkgs/by-name/co/cook-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index c7038e02b8f9..48ea0f050fc3 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -66,7 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cook";
     maintainers = [
       lib.maintainers.emilioziniades
-      lib.maintainers.ginkogruen
       lib.maintainers.pinage404
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
