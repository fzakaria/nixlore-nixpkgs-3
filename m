From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261217 -> 11.0-20261222
Date: Tue, 22 Dec 2026 21:36:34 +0000
Message-ID: <606160.patch.99672a9cfcfe@nixpkgs.nixlore.dev>
In-Reply-To: <606160@nixpkgs.nixlore.dev>
References: <606160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606160/commits/99672a9cfcfe0e79b491a1043aadda784e6444ec
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261222
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261217...wineland-11.0-20261222
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index a3791aae2dfe..161ac6951dfa 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261217";
+  version = "11.0-20261222";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-8j473SC+WwokgUmsw/1DmKHUQGSaAONC+rXXAxIEKzk=";
+        hash = "sha256-mbNe/L7OVOIMFWJ/lUtpFXnaLMr/PgZYZv/laS5qDgM=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
