From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/48] cook-cli: remove myself from maintainers
Date: Mon, 07 Dec 2026 12:51:14 +0000
Message-ID: <598753.patch.98fb01cff8b8@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/98fb01cff8b8cfce7f6dee2cebd84795e96bf89f
X-GitHub-Login: Guelakais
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
