From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/92] peertube: 9.0.0 -> 9.0.1
Date: Fri, 18 Dec 2026 20:43:25 +0000
Message-ID: <604396.patch.e16c02f7d630@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/e16c02f7d630b5cfe030de0d4c659c4a6f726f6a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Chocobozzz/PeerTube/blob/v9.0.1/CHANGELOG.md
Diff: https://github.com/Chocobozzz/PeerTube/compare/v9.0.0...v9.0.1
(cherry picked from commit 9a7dac695995e8d64d6a1732c773b125bd3e032a)
---
 pkgs/by-name/pe/peertube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
index df2874c31e49..14292dc3ca6c 100644
--- a/pkgs/by-name/pe/peertube/package.nix
+++ b/pkgs/by-name/pe/peertube/package.nix
@@ -22,7 +22,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "peertube";
-  version = "9.0.0";
+  version = "9.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Chocobozzz";
     repo = "PeerTube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P/JrSSCt8Am8dHYxzFjJdfuuEgke3+4Vx2ON1YCipYE=";
+    hash = "sha256-7JUNqVb5b8GxHxLFJDMkIKjdgI6v1wEn6FKaUGAE5wU=";
   };
 
   outputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-e+e8YCgxqbi+ip7qFdSEYugNkLUUsIQcD6Rtid3hjng=";
+    hash = "sha256-4GADhDU5MfY7phykV7nylu08injxfw73lr1txdkEG80=";
   };
 
   nativeBuildInputs = [
