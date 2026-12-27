From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261222 -> 11.0-20261226
Date: Sun, 27 Dec 2026 01:56:07 +0000
Message-ID: <607851.patch.df1a15d0dfc1@nixpkgs.nixlore.dev>
In-Reply-To: <607851@nixpkgs.nixlore.dev>
References: <607851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607851/commits/df1a15d0dfc17e70be3dc5e50ba3eeb661920650
X-GitHub-Login: keenanweaver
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
