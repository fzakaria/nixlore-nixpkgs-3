From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261217 -> 11.0-20261222
Date: Tue, 22 Dec 2026 21:36:36 +0000
Message-ID: <606160.patch.f2481338f947@nixpkgs.nixlore.dev>
In-Reply-To: <606160@nixpkgs.nixlore.dev>
References: <606160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606160/commits/f2481338f9477be00b3d96dd571eb9f86e0851bb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261222
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261217...wineland-11.0-20261222
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 5f270086d0f0..981cd8b95408 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261217";
+  version = "11.0-20261222";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-KtZozglWQIzBCg2HJ7bEeiRRvdVBKsy5/tYONbjKkE8=";
+        hash = "sha256-i+OhvuoVAbl4EdCWzq4E4rjuR41oZUQ/fH9lD4sjMgc=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
