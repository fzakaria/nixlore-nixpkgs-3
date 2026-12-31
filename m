From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lz4: 1.11.1 -> 1.12.0
Date: Thu, 31 Dec 2026 07:40:55 +0000
Message-ID: <609735.patch.eaf03daa35e4@nixpkgs.nixlore.dev>
In-Reply-To: <609735@nixpkgs.nixlore.dev>
References: <609735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609735/commits/eaf03daa35e4f9ccba25bbc89924800eb00a7b0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lz4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index d026cfed3c5b..7de01f81e037 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lz4";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     repo = "lz4";
     owner = "lz4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZuizCK3zcF4BEn5g9s0XhHOUvzgEFA4h66BM+bfUDSA=";
+    hash = "sha256-Nv4lFnooLvpzUHgBQyIIqxRAcQMHzlVoOtjGDn+fP7Q=";
   };
 
   nativeBuildInputs = [
