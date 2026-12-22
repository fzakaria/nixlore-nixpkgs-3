From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261217 -> 11.0-20261222
Date: Tue, 22 Dec 2026 21:36:35 +0000
Message-ID: <606160.patch.d25673fb5597@nixpkgs.nixlore.dev>
In-Reply-To: <606160@nixpkgs.nixlore.dev>
References: <606160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606160/commits/d25673fb5597ab674274f8bdc9bb9e03112339c1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261222
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261217...wineland-11.0-20261222
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index a1be6227ee08..bce8ca8dd849 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261217";
+  version = "11.0-20261222";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-Y8CjXQNAhApjJkykJeEMPzyYGp2r4emSWiVurtis+/I=";
+        hash = "sha256-swc9zyMuNLyOpodjHLoa9zoZP33hqY+wVEIvUZUEID4=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
