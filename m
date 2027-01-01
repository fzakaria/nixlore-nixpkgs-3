From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261226 -> 11.0-20261231
Date: Fri, 01 Jan 2027 23:40:02 +0000
Message-ID: <610357.patch.c9a1e118ee3d@nixpkgs.nixlore.dev>
In-Reply-To: <610357@nixpkgs.nixlore.dev>
References: <610357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610357/commits/c9a1e118ee3d08fe1a62996feef2c554db52266e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261231
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261226...wineland-11.0-20261231
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index caa5179bfebd..c30609ca0674 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
   # nixpkgs-update: no auto update
-  version = "11.0-20261226";
+  version = "11.0-20261231";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-y2FEGCFi6BrNZt1k9bs5h5itrXhUJwXRif40mMxr4Ms=";
+        hash = "sha256-eX9hzDexfWy0yv7sydXKia6k+KNEGnc5JgBh3+Pmy8M=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
