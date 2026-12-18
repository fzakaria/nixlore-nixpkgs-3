From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tptp: 10.0.0 -> 10.0.1
Date: Fri, 18 Dec 2026 19:07:29 +0000
Message-ID: <604356.patch.8951964c66e9@nixpkgs.nixlore.dev>
In-Reply-To: <604356@nixpkgs.nixlore.dev>
References: <604356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604356/commits/8951964c66e95cc3c2fa141cfe9babf4a4f27cad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tptp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tptp/package.nix b/pkgs/by-name/tp/tptp/package.nix
index 426b6e0cfc7f..309d7128a552 100644
--- a/pkgs/by-name/tp/tptp/package.nix
+++ b/pkgs/by-name/tp/tptp/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "TPTP";
-  version = "10.0.0";
+  version = "10.0.1";
 
   src = fetchurl {
     urls = [
       "https://tptp.org/TPTP/Distribution/TPTP-v${version}.tgz"
       "https://storage.googleapis.com/tptp-web/TPTP/Archive/TPTP-v${version}.tgz"
     ];
-    hash = "sha256-8jwsuExQHyyUQaTAVhEdTbmh4H3HRCF2BWP/DikXSZ4=";
+    hash = "sha256-4b6wtSFzFZz+cGvo62WYDYvkgtxD035uEppuRQBkpvU=";
   };
 
   nativeBuildInputs = [
