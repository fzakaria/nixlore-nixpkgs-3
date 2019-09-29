From: "Tom Ient" <tom@ient.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtk3-nocsd: 3 -> 3.0.1
Date: Sun, 29 Sep 2019 18:52:37 +0000
Message-ID: <70030.patch.69944010bd10@nixpkgs.nixlore.dev>
In-Reply-To: <70030@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030/commits/69944010bd109916870e2b001db109faf08a903a
X-GitHub-Login: Abbie5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use ZaWertun's actively maintained fork
---
 pkgs/development/libraries/gtk3-nocsd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gtk3-nocsd/default.nix b/pkgs/development/libraries/gtk3-nocsd/default.nix
index b850d11fc384..6ca8a317e210 100644
--- a/pkgs/development/libraries/gtk3-nocsd/default.nix
+++ b/pkgs/development/libraries/gtk3-nocsd/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk3-nocsd";
-  version = "3";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
-    owner = "PCMan";
-    repo = "gtk3-nocsd";
+    owner = "ZaWertun";
+    repo = "${pname}";
     rev = "v${version}";
-    sha256 = "1x3bk03qilnvbrg7xgw26his5w21lwsbvy4ll23inqfyh4rszllb";
+    sha256 = "035rrn9jq9bdfkmmj6xl4q8paqx7xf3hxsw6gslgk86sh7x56lvi";
   };
 
   nativeBuildInputs = [
