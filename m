From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261211-hf1 -> 11.0-20261217
Date: Thu, 17 Dec 2026 23:28:01 +0000
Message-ID: <603995.patch.6d41b1ecc146@nixpkgs.nixlore.dev>
In-Reply-To: <603995@nixpkgs.nixlore.dev>
References: <603995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603995/commits/6d41b1ecc14658abcc166822f9b2765bf47171c1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261217

https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261211-hf1...wineland-11.0-20261217
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index 0baf85ccf842..a1be6227ee08 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261211-hf1";
+  version = "11.0-20261217";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-jPFE9tRZtNf3SNGouhM85JAbDL43SH/4nOng3dw38vQ=";
+        hash = "sha256-Y8CjXQNAhApjJkykJeEMPzyYGp2r4emSWiVurtis+/I=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
