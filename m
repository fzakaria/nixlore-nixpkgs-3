From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-ge-bin: GE-Proton11-17 -> GE-Proton11-19
Date: Wed, 23 Dec 2026 18:14:23 +0000
Message-ID: <606568.patch.2fe66d40563f@nixpkgs.nixlore.dev>
In-Reply-To: <606568@nixpkgs.nixlore.dev>
References: <606568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606568/commits/2fe66d40563f03963e794d0637c616c8d58663dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 841017cee49ad597438b7f8301400fbfafafb708)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 844300b0b225..fdfee1c764a4 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -15,21 +15,21 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "GE-Proton";
 
   pname = "proton-ge-bin";
-  version = "GE-Proton11-17";
+  version = "GE-Proton11-19";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-dZQ1aV2tC5OD0Z/6HrctckTeWTXYP1h3fPy2Hhj1IzE=";
+        hash = "sha256-Q4C1QvTd1Smnn4cisDpKZkmldcCVGdcdCBLLwsbTXr0=";
       };
     };
     "aarch64-linux" = {
       toolName = "${finalAttrs.version}-aarch64";
       src = fetchzip {
         url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-        hash = "sha256-mSGat9Mamh6yrWdBmZy3gdpi+aZNwHv8FgyFvJ9glX8=";
+        hash = "sha256-ouaWPnqo3nh3UQ06e6D3r8tMUFfWSuk4qrTekMjVDfk=";
       };
     };
   };
