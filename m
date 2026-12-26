From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystalline: 0.20.0 -> 0.20.1
Date: Sat, 26 Dec 2026 00:25:12 +0000
Message-ID: <607454.patch.d9761a384a4b@nixpkgs.nixlore.dev>
In-Reply-To: <607454@nixpkgs.nixlore.dev>
References: <607454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607454/commits/d9761a384a4b4e22893ead203f6867d812c6deea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/crystalline/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index 92d348d4479f..b37ae546c98d 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.20.0";
+  version = "0.20.1";
   src = fetchFromGitHub {
     owner = "elbywan";
     repo = "crystalline";
     tag = "v${version}";
-    hash = "sha256-YT7CPTPUf5OyidRwX5o9ywb/X0lR+ORR6emLAvjhkAY=";
+    hash = "sha256-HDzWcFdUUfKOatFfoqea8Qe404TfVr5nj/a9Ozpcrac=";
   };
 in
 crystal.buildCrystalPackage {
