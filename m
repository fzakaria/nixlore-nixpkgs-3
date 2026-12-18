From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] proton-wineland-bin: 11.0-20261222 -> 11.0-20261226
Date: Fri, 18 Dec 2026 23:04:08 +0000
Message-ID: <604439.patch.26f8629e4782@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/26f8629e4782e961243bd1de73b031912cf6fd29
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261226
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261222...wineland-11.0-20261226
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index 161ac6951dfa..60752c1e8b94 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261222";
+  version = "11.0-20261226";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-mbNe/L7OVOIMFWJ/lUtpFXnaLMr/PgZYZv/laS5qDgM=";
+        hash = "sha256-60/1G4MgUEUZr9vic8I/wl0laxJbvwyafCC7jRjCRzw=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
