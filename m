From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] c-blosc2: 3.7.0 -> 3.9.2
Date: Sun, 11 Jan 2026 05:17:51 +0000
Message-ID: <478929.patch.d2e548cce29b@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/d2e548cce29bebf9e572f53045faf95e2b6908b2
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Blosc/c-blosc2/compare/v3.7.0...v3.9.2

Changelog: https://github.com/Blosc/c-blosc2/releases/tag/v3.9.2
---
 pkgs/by-name/c-/c-blosc2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index e74a474ec529..f4157e2a4390 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "3.7.0";
+  version = "3.9.2";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
+    sha256 = "sha256-39lq88DZ7cv8LN4h+VrcUf1+by5kjnVC427ey8M+5+Y=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
