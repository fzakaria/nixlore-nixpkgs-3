From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261222 -> 11.0-20261226
Date: Sun, 27 Dec 2026 01:56:09 +0000
Message-ID: <607851.patch.74b529ba06e4@nixpkgs.nixlore.dev>
In-Reply-To: <607851@nixpkgs.nixlore.dev>
References: <607851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607851/commits/74b529ba06e48cb9b20a4844eef25796c26c6500
X-GitHub-Login: keenanweaver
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
