From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] proton-wineland-v3-bin: 11.0-20261222 -> 11.0-20261226
Date: Fri, 18 Dec 2026 23:04:09 +0000
Message-ID: <604439.patch.2fc2e71402d4@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/2fc2e71402d4c2de4c2dcb76c8aee6698e0836fb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261226
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261222...wineland-11.0-20261226
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index bce8ca8dd849..1aa4a40ef39d 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261222";
+  version = "11.0-20261226";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-swc9zyMuNLyOpodjHLoa9zoZP33hqY+wVEIvUZUEID4=";
+        hash = "sha256-y2FEGCFi6BrNZt1k9bs5h5itrXhUJwXRif40mMxr4Ms=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
