From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto: 59.2 -> 60.0
Date: Mon, 21 Dec 2026 17:43:36 +0000
Message-ID: <605626.patch.593232c71369@nixpkgs.nixlore.dev>
In-Reply-To: <605626@nixpkgs.nixlore.dev>
References: <605626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605626/commits/593232c71369b79f371999bdd2dda8958ead0a7b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index 4b9136c7da0a..f38283e56f85 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -95,7 +95,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfetto";
-  version = "59.2";
+  version = "60.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "perfetto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nLNCXU388saxREO/IbH95ChhnPFsk1keLR2KnLOAPsk=";
+    hash = "sha256-4LylbareoqAhXRrTcZOwTEumRNrrABBNwEXl2BXmATk=";
   };
 
   outputs = [
