From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] zls_0_17: 0.17.0 -> 0.17.1
Date: Mon, 07 Dec 2026 12:51:32 +0000
Message-ID: <598753.patch.93d514c8fc96@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/93d514c8fc96e50df687f0cac74b117dc1d15f63
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zigtools/zls/releases/tag/0.17.1
Diff: https://github.com/zigtools/zls/compare/0.17.0...0.17.1
---
 pkgs/development/tools/zls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 80030f552b32..fcfbaee6b6d1 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -96,14 +96,14 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
   };
 
   zls_0_17 = finalAttrs: {
-    version = "0.17.0";
+    version = "0.17.1";
 
     src = fetchFromGitHub {
       owner = "zigtools";
       repo = "zls";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-T9M+HveJagHY6EMvwpwlF9TrxmliefkuZ0NZ5Z1Ar90=";
+      hash = "sha256-Uumcr1z2C6Z+NJUAuVzZscqvLetJSffNiHIvJnoHUK0=";
     };
 
     zigDeps = zig_0_17.fetchDeps {
