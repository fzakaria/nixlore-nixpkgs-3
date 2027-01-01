From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261226 -> 11.0-20261231
Date: Fri, 01 Jan 2027 23:40:01 +0000
Message-ID: <610357.patch.7d8b488ebc97@nixpkgs.nixlore.dev>
In-Reply-To: <610357@nixpkgs.nixlore.dev>
References: <610357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610357/commits/7d8b488ebc97b390ed8730770989aad5ea09c2b6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261231
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261226...wineland-11.0-20261231
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index b3dee1d8e879..b895b0bd68fd 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261226";
+  version = "11.0-20261231";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-60/1G4MgUEUZr9vic8I/wl0laxJbvwyafCC7jRjCRzw=";
+        hash = "sha256-8uh00EIN8fiExyx8sXuE1XnJCZJ5u81BHVc/c9xKkjs=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
