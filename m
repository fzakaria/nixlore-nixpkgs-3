From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-health-probe: 0.4.64 -> 0.4.65
Date: Sun, 20 Dec 2026 17:05:49 +0000
Message-ID: <605123.patch.f2f8ead4da92@nixpkgs.nixlore.dev>
In-Reply-To: <605123@nixpkgs.nixlore.dev>
References: <605123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605123/commits/f2f8ead4da920bfb1020af6ea21039b2d96a40b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index 3f401447555b..6b548fb72a68 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-health-probe";
-  version = "0.4.64";
+  version = "0.4.65";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-health-probe";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Hm85KycNQNz5SClTJGn9Enq0DJD+6xaMPgcGNRC0fgc=";
+    hash = "sha256-wL0mWT1Wxtuq7w6oRblX1fSOidV97O4DmusL0cR5Po8=";
   };
 
   tags = [
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     "-X main.versionTag=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-YjP8XVxaKn52587HkKvUO8VEEBNtjQw4zq5iBn+HA94=";
+  vendorHash = "sha256-hXSNYYM22bR5RwxnTgpTgjmj3O7f2LGrY8CctKaWWsQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
