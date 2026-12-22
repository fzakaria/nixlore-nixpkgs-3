From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-aitum-multistream: 1.0.10 -> 1.1.0
Date: Tue, 22 Dec 2026 21:36:22 +0000
Message-ID: <606159.patch.5a634adbc48a@nixpkgs.nixlore.dev>
In-Reply-To: <606159@nixpkgs.nixlore.dev>
References: <606159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606159/commits/5a634adbc48a441666f4baa79e440e5e32841ec7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-aitum-multistream/package.nix                 | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-multistream/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-multistream/package.nix
index 2a01b1e0aa4d..ec2682d8feb4 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-multistream/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-aitum-multistream/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-aitum-multistream";
-  version = "1.0.10";
+  version = "1.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Aitum";
     repo = "obs-aitum-multistream";
     tag = finalAttrs.version;
-    hash = "sha256-XCJNjfHn2q1GSFi/7ENwuNvwvRPNh0lU2O2v2fbuiDs=";
+    hash = "sha256-M6fxgADAaOYy6HA5iOLEPJ+J9ihYd2IeEP+FhzgD1wk=";
   };
 
   nativeBuildInputs = [ cmake ];
