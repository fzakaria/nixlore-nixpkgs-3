From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261211-hf1 -> 11.0-20261217
Date: Thu, 17 Dec 2026 23:28:00 +0000
Message-ID: <603995.patch.90599cb3aee1@nixpkgs.nixlore.dev>
In-Reply-To: <603995@nixpkgs.nixlore.dev>
References: <603995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603995/commits/90599cb3aee1b04b8f3a4fdf54be7cfdb58f4dc4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261217

https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261211-hf1...wineland-11.0-20261217
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index b42ac2ba5c3c..a3791aae2dfe 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261211-hf1";
+  version = "11.0-20261217";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-l7YCHLLmiym+VlLHQoY0+QA2vNnaZHUFg/E6BqPIzx8=";
+        hash = "sha256-8j473SC+WwokgUmsw/1DmKHUQGSaAONC+rXXAxIEKzk=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
