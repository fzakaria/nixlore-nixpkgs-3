From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: 9.0.0 -> 9.0.1
Date: Tue, 15 Dec 2026 08:17:29 +0000
Message-ID: <602681.patch.9a7dac695995@nixpkgs.nixlore.dev>
In-Reply-To: <602681@nixpkgs.nixlore.dev>
References: <602681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602681/commits/9a7dac695995e8d64d6a1732c773b125bd3e032a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Chocobozzz/PeerTube/blob/v9.0.1/CHANGELOG.md
Diff: https://github.com/Chocobozzz/PeerTube/compare/v9.0.0...v9.0.1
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
