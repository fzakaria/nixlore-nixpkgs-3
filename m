From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opl3bankeditor: 1.5.1-unstable-2026-09-28 -> 1.5.1-unstable-2026-12-24
Date: Mon, 28 Dec 2026 15:17:39 +0000
Message-ID: <608534.patch.d65592dd37e9@nixpkgs.nixlore.dev>
In-Reply-To: <608534@nixpkgs.nixlore.dev>
References: <608534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608534/commits/d65592dd37e9934bab24308ed9b795d624f44486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 472a8924260a..482778ff6697 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
-  version = "1.5.1-unstable-2026-09-28";
+  version = "1.5.1-unstable-2026-12-24";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "5c4f5d1770f1d67a6af54fc3a5ea4e9adc9c1996";
+    rev = "db399a954aacea2a36c6f76dad301d6e9fb6634a";
     fetchSubmodules = true;
-    hash = "sha256-BEFZzf+dtaRsAsUk0r5Fxg1oENE+wU4z4cj2L6UR2AE=";
+    hash = "sha256-ZjpkfBIMGDauFFYbPzgAFeLD6eRvaPV7RC4xWWpkwDI=";
   };
 
   nativeBuildInputs = [
