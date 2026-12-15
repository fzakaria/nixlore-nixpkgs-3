From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ly: 1.5.0 -> 1.5.1
Date: Tue, 15 Dec 2026 14:38:47 +0000
Message-ID: <602794.patch.e105e8784728@nixpkgs.nixlore.dev>
In-Reply-To: <602794@nixpkgs.nixlore.dev>
References: <602794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602794/commits/e105e8784728da0b4e2126bc1125485d6fe3fa35
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215143847.U6fMPDWuQVxR1ds5Nj0ZHm7t3SGZrCt3Fyuk0ApZ2ug@z>

---
 pkgs/by-name/ly/ly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 40e7103aaee1..2545f38488e9 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ly";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromCodeberg {
     owner = "fairyglade";
     repo = "ly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-inrfs8c9ga1IJM1xm6KVxWpp2iubHSGpEM5s5hyJdcE=";
+    hash = "sha256-14pEoLRmJ7VkvAN3kKytMO6f94cRSTqdJeGJ6yZLQ4c=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-ZaWJuJkQyx5eQlwOVmdz3BCrYddDNmKnP7QVYARSFp8=";
+    hash = "sha256-c/SG2ant3x7kwE/t5FOd6NZpIY1sp/nXf1ASqfcAo0o=";
   };
 
   postConfigure = ''
