From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] proton-wineland-wow64-bin: 11.0-20261222 -> 11.0-20261226
Date: Fri, 18 Dec 2026 23:04:10 +0000
Message-ID: <604439.patch.fefc28d27dfd@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/fefc28d27dfd30587a195ec1521b272662233048
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261226
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261222...wineland-11.0-20261226
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 981cd8b95408..33f1cfc11e81 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261222";
+  version = "11.0-20261226";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-i+OhvuoVAbl4EdCWzq4E4rjuR41oZUQ/fH9lD4sjMgc=";
+        hash = "sha256-VBeUXzeI/G/qK4Ek9uMahQehAcOSxgGKrS2tBAShQ8Q=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
