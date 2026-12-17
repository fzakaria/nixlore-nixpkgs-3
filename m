From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hath-rust: 1.19.0 -> 1.19.1
Date: Thu, 17 Dec 2026 17:41:37 +0000
Message-ID: <603860.patch.519d6bf856c0@nixpkgs.nixlore.dev>
In-Reply-To: <603860@nixpkgs.nixlore.dev>
References: <603860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603860/commits/519d6bf856c03f858600d60318c74d6a16f1835e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hath-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
index 6f5f2d3a33f2..d6f395f7a1fd 100644
--- a/pkgs/by-name/ha/hath-rust/package.nix
+++ b/pkgs/by-name/ha/hath-rust/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hath-rust";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "james58899";
     repo = "hath-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WPGQOLSRDVQHnhEHaiVJLEtZVhckHDldIJKCTpy0LQY=";
+    hash = "sha256-cofQLTv1r6yLKZuAbb3iOU8P+0FRG4ITSseWSqpRkY8=";
   };
 
-  cargoHash = "sha256-gC3Ca0Db/zZtMJO08VuRLMm4EGNcs6HF++b5tlaON2g=";
+  cargoHash = "sha256-CNebGPgXgg1DmxUHFddpdhPctITb2fCWiHS9/NJTOyM=";
 
   nativeBuildInputs = [ pkg-config ];
 
