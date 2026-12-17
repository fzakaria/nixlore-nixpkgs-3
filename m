From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] couchdb3: pin to beamMinimal28Packages
Date: Thu, 17 Dec 2026 19:11:18 +0000
Message-ID: <603892.patch.07dc80ee773d@nixpkgs.nixlore.dev>
In-Reply-To: <603892@nixpkgs.nixlore.dev>
References: <603892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603892/commits/07dc80ee773dc9dc25594499a06f1e82e81bc461
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/couchdb3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/couchdb3/package.nix b/pkgs/by-name/co/couchdb3/package.nix
index 0e6c4e920fca..9afd76f4023a 100644
--- a/pkgs/by-name/co/couchdb3/package.nix
+++ b/pkgs/by-name/co/couchdb3/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  beamMinimalPackages,
+  beamMinimal28Packages,
   icu,
   openssl,
   python3,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
-    beamMinimalPackages.erlang
+    beamMinimal28Packages.erlang
   ];
 
   buildInputs = [
