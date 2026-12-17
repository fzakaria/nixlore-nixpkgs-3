From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261211-hf1 -> 11.0-20261217
Date: Thu, 17 Dec 2026 23:28:02 +0000
Message-ID: <603995.patch.d87fe0dc9a61@nixpkgs.nixlore.dev>
In-Reply-To: <603995@nixpkgs.nixlore.dev>
References: <603995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603995/commits/d87fe0dc9a61e458151691187e2432de675b85dd
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261217

https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261211-hf1...wineland-11.0-20261217
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 71117597cfd7..5f270086d0f0 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261211-hf1";
+  version = "11.0-20261217";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-ZZJQa2/XxUZvMWBRRITtSvbdLk40tA6MhiENRaGU9Do=";
+        hash = "sha256-KtZozglWQIzBCg2HJ7bEeiRRvdVBKsy5/tYONbjKkE8=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
