From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lite-xl: 2.1.8 -> 2.1.9
Date: Thu, 31 Dec 2026 15:11:52 +0000
Message-ID: <609863.patch.daee11008088@nixpkgs.nixlore.dev>
In-Reply-To: <609863@nixpkgs.nixlore.dev>
References: <609863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609863/commits/daee110080889d4aae616eb7575c191c19a41005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lite-xl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index 0b33de1c3843..ab509e6d0bda 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lite-xl";
-  version = "2.1.8";
+  version = "2.1.9";
 
   src = fetchFromGitHub {
     owner = "lite-xl";
     repo = "lite-xl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9JpD7f5vOGhLW8dBjjYUI5PSaz/XWW5sIOZCAbKhxtE=";
+    hash = "sha256-CLUYMvEmVPhfCMm/PJgGLhJwmTeCkhPBiW7VTb479M4=";
   };
 
   nativeBuildInputs = [
