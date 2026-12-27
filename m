From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedds-cxx: 11.1.0 -> 11.1.1
Date: Sun, 27 Dec 2026 23:39:42 +0000
Message-ID: <608271.patch.429866d09b54@nixpkgs.nixlore.dev>
In-Reply-To: <608271@nixpkgs.nixlore.dev>
References: <608271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608271/commits/429866d09b5413f505cd95c5c9e6d484e9a6bd20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedds-cxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds-cxx/package.nix b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
index 9f4bae06d415..c4b67a0308a0 100644
--- a/pkgs/by-name/cy/cyclonedds-cxx/package.nix
+++ b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds-cxx";
-  version = "11.1.0";
+  version = "11.1.1";
 
   outputs = [
     "out"
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds-cxx";
     tag = finalAttrs.version;
-    hash = "sha256-sTplnqRxVvui2YHcTMRjsbvKUxlPezyddS6AQWRbQi0=";
+    hash = "sha256-9A0q1XS33d8q6W8roLKMEuySS+0C/gxZ6umH9v9aJHc=";
   };
 
   nativeBuildInputs = [ cmake ];
