From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261226 -> 11.0-20261231
Date: Fri, 01 Jan 2027 23:40:03 +0000
Message-ID: <610357.patch.2168f1879eb6@nixpkgs.nixlore.dev>
In-Reply-To: <610357@nixpkgs.nixlore.dev>
References: <610357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610357/commits/2168f1879eb6fc6d153d6fe96440627836cfe1bf
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261231
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261226...wineland-11.0-20261231
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 3b8059165421..71ea547d376f 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
   # nixpkgs-update: no auto update
-  version = "11.0-20261226";
+  version = "11.0-20261231";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-VBeUXzeI/G/qK4Ek9uMahQehAcOSxgGKrS2tBAShQ8Q=";
+        hash = "sha256-nmVpmex/zSuM3PBhoCBxPrjR01DcHgQQ+/fGSdAM2ms=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
