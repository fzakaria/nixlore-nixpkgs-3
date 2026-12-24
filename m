From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] praat: 7.0.03 -> 7.0.04
Date: Thu, 24 Dec 2026 12:40:59 +0000
Message-ID: <606891.patch.f43ebe4d6e71@nixpkgs.nixlore.dev>
In-Reply-To: <606891@nixpkgs.nixlore.dev>
References: <606891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606891/commits/f43ebe4d6e71182a6057d77cb26e1364f058b855
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praat/praat.github.io/compare/v7.0.03...v7.0.04

Changelog: https://github.com/praat/praat.github.io/releases/tag/v7.0.04
---
 pkgs/by-name/pr/praat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/praat/package.nix b/pkgs/by-name/pr/praat/package.nix
index b2349055bcae..76163cb49044 100644
--- a/pkgs/by-name/pr/praat/package.nix
+++ b/pkgs/by-name/pr/praat/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "praat";
-  version = "7.0.03";
+  version = "7.0.04";
 
   src = fetchFromGitHub {
     owner = "praat";
     repo = "praat.github.io";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-53kFJxpAWuVB071ERK2FtcDUuwvlggHycIAXOR2zcBA=";
+    hash = "sha256-KRQH73zoyFeJ4GHyUmQJ7jTbbS+2Xvit24VM+mpbQjk=";
   };
 
   strictDeps = true;
