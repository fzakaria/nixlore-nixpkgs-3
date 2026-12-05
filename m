From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildmidi: 0.5.0 -> 0.5.2
Date: Sat, 05 Dec 2026 00:44:48 +0000
Message-ID: <597739.patch.476d63e5322b@nixpkgs.nixlore.dev>
In-Reply-To: <597739@nixpkgs.nixlore.dev>
References: <597739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597739/commits/476d63e5322be5f967d0c9dcd7c81ca297683879
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wildmidi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wildmidi/package.nix b/pkgs/by-name/wi/wildmidi/package.nix
index d9f52fde0ed3..2fa891695c42 100644
--- a/pkgs/by-name/wi/wildmidi/package.nix
+++ b/pkgs/by-name/wi/wildmidi/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wildmidi";
-  version = "0.5.0";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "Mindwerks";
     repo = "wildmidi";
     tag = "wildmidi-${finalAttrs.version}";
-    hash = "sha256-KFJW2m7TJ0RExK/C0XHyOefKGFLUszl7Jh6l10NjeHM=";
+    hash = "sha256-462Wb5xed5fqCxingIjF8YaWtrlM0DWmbHqTE0L7L6A=";
   };
 
   nativeBuildInputs = [ cmake ];
