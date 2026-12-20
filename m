From: "Mausimux" <56847436+Mausimux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] millennium: 3.8.0-beta.1 -> 3.8.0
Date: Sun, 20 Dec 2026 20:35:13 +0000
Message-ID: <605196.patch.44b8e4b64cc3@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196/commits/44b8e4b64cc34a45bba38f1c680551eed6922d41
X-GitHub-Login: Mausimux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 752166471e7c..bb71619852f3 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -29,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.8.0-beta.1";
+  version = "3.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VBHCtdy9jnP9fH8TEPwcfacuGjOf2BIWTgMK7CyWOKk=";
+    hash = "sha256-SOkDlY1MXYbGr9AWO0iB3zcxl4SJ6w4A8kuIazCVMMY=";
   };
 
   nativeBuildInputs = [
