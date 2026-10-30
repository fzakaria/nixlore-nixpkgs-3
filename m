From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samplv1: 1.5.0 -> 1.5.3
Date: Fri, 30 Oct 2026 13:13:49 +0000
Message-ID: <580979.patch.a372802c2fc9@nixpkgs.nixlore.dev>
In-Reply-To: <580979@nixpkgs.nixlore.dev>
References: <580979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580979/commits/a372802c2fc9a058013386b631a3852e276fe075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samplv1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/samplv1/package.nix b/pkgs/by-name/sa/samplv1/package.nix
index 592e973a5e1f..2a80aa107c16 100644
--- a/pkgs/by-name/sa/samplv1/package.nix
+++ b/pkgs/by-name/sa/samplv1/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "samplv1";
-  version = "1.5.0";
+  version = "1.5.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/samplv1/samplv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-EzmkDwxU6C8/ExQUQ3dWW2Tez8h/cg8Q+x6CWfnL5kw=";
+    hash = "sha256-RiiWQFBa3WJ8VMGtfplHOCseYkpCfM5DI6YWkeRfxqs=";
   };
 
   nativeBuildInputs = [
