From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] llhttp: 9.4.4 -> 9.5.0
Date: Thu, 24 Dec 2026 09:41:01 +0000
Message-ID: <606832.patch.1c3a844cd741@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/1c3a844cd741f43d1392b00ee80c974d58f37f48
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094101.xTB9SM05kcpByjUObhJxNzRyf2t61M_5W99kT8pkPTQ@z>

(cherry picked from commit 8e7b2a73b511ef94e0aec282728b58e8c28dbf24)
---
 pkgs/by-name/ll/llhttp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
index 7962cab0bbbe..71712e45a41d 100644
--- a/pkgs/by-name/ll/llhttp/package.nix
+++ b/pkgs/by-name/ll/llhttp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "llhttp";
-  version = "9.4.4";
+  version = "9.5.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "llhttp";
     tag = "release/v${finalAttrs.version}";
-    hash = "sha256-ZJVC37wbsZ7DbqtiaQqe1EVYTsR7tNxXUQT5L8rbACo=";
+    hash = "sha256-5wLmxEb7Ow+Se02Y3RHegQMhOSsMfpHGoH0XwqJaJRk=";
   };
 
   outputs = [
