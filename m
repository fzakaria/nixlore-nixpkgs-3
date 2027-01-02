From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsop: 0.14.0 -> 0.15.1
Date: Sat, 02 Jan 2027 07:53:11 +0000
Message-ID: <610478.patch.ea3577521afc@nixpkgs.nixlore.dev>
In-Reply-To: <610478@nixpkgs.nixlore.dev>
References: <610478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610478/commits/ea3577521afce3be072438c5b58d8fc39c566ac0
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/heiko/rsop/compare/rsop/v0.14.0...rsop/v0.15.1
---
 pkgs/by-name/rs/rsop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
index 5bcbb9790588..84b5e613427a 100644
--- a/pkgs/by-name/rs/rsop/package.nix
+++ b/pkgs/by-name/rs/rsop/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsop";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromCodeberg {
     owner = "heiko";
     repo = "rsop";
     rev = "rsop/v${finalAttrs.version}";
-    hash = "sha256-WkUZFjIH+Z6m51M717L7r+xzF04Yj+Rykxef3rpW3VU=";
+    hash = "sha256-eQA6O7fiuPgV2YR52AhuEqC75y8h3whfPqjhV5BEmZI=";
   };
 
-  cargoHash = "sha256-iqAMcDVWDKhyHqQyKd48BbA28X2QqzcejcmZmR3KAh8=";
+  cargoHash = "sha256-q8AlOTQTzZbYgxAwxZT6cgad5BFTM1M6qySLDhs+AAM=";
 
   nativeBuildInputs = [ pkg-config ];
 
