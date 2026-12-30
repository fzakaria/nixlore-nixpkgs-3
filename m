From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.12.17-8890.g430a9f0 -> 2026.12.30-9046.g4ac2070
Date: Wed, 30 Dec 2026 10:12:26 +0000
Message-ID: <609378.patch.f06ce08eb5df@nixpkgs.nixlore.dev>
In-Reply-To: <609378@nixpkgs.nixlore.dev>
References: <609378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609378/commits/f06ce08eb5dfc93e9bf28aa00a5c57ef61ae6893
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 7852bd399092..b94a34802f69 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.12.17-8890.g430a9f0";
+  version = "2026.12.30-9046.g4ac2070";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Th2fvIlNkm6lDaN9ZCHwOEo0rfJrPeerqMb8jmxr2Jc=";
+    hash = "sha256-/8GAAkUyxHaUyM7sTc/qKoLOakBknPZiAXlW4P0K/Zc=";
   };
 
   patches = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-Pu3fB7sgzKXhH6ePbdd5BqUr+oUFsN8AP5PVVHZXy5Y=";
+    hash = "sha256-iTE6N/UlapdTr0x1zSWKjMbb9M2rd9bfNYyYww7/kWA=";
     pnpm = pnpm_12;
   };
 
