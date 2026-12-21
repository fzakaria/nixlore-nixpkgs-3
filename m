From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsop: 0.13.0 -> 0.14.0
Date: Mon, 21 Dec 2026 18:33:38 +0000
Message-ID: <605643.patch.71289ed246d2@nixpkgs.nixlore.dev>
In-Reply-To: <605643@nixpkgs.nixlore.dev>
References: <605643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605643/commits/71289ed246d2bc4bd746efbfa46392c15e5d14d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
index 091317b4dc76..5bcbb9790588 100644
--- a/pkgs/by-name/rs/rsop/package.nix
+++ b/pkgs/by-name/rs/rsop/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsop";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromCodeberg {
     owner = "heiko";
     repo = "rsop";
     rev = "rsop/v${finalAttrs.version}";
-    hash = "sha256-0+xmdJcEIRbJClvDbRuBff4A82X6c2MvgZevud1+RFs=";
+    hash = "sha256-WkUZFjIH+Z6m51M717L7r+xzF04Yj+Rykxef3rpW3VU=";
   };
 
-  cargoHash = "sha256-JRK4e0uiIVnev4cWsnZ7MpGceFwGQpq2aWrqh8rLfm0=";
+  cargoHash = "sha256-iqAMcDVWDKhyHqQyKd48BbA28X2QqzcejcmZmR3KAh8=";
 
   nativeBuildInputs = [ pkg-config ];
 
