From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] noctalia-greeter: 1.7.2 -> 1.7.3
Date: Mon, 14 Dec 2026 16:49:58 +0000
Message-ID: <602393.patch.64017d22822b@nixpkgs.nixlore.dev>
In-Reply-To: <602393@nixpkgs.nixlore.dev>
References: <602393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602393/commits/64017d22822b02653df756e4f1b6cd8fbe56048d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noctalia-dev/noctalia-greeter/releases/tag/v1.7.3
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
index b082176112d0..9c21fb9e4c0d 100644
--- a/pkgs/by-name/no/noctalia-greeter/package.nix
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noctalia-greeter";
-  version = "1.7.2";
+  version = "1.7.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "noctalia-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hjn3k+JTBRZ7vXgnxw2tZkDrAMn65BHLzw8M1KjBKxM=";
+    hash = "sha256-Q6zDDUanMwSYgIL3VQfwHMN7pnUv/VYac1R3uCHFVYo=";
   };
 
   nativeBuildInputs = [
