From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adhammer: 1.6.1 -> 1.7.1
Date: Wed, 23 Dec 2026 10:01:10 +0000
Message-ID: <606337.patch.a9694bc66422@nixpkgs.nixlore.dev>
In-Reply-To: <606337@nixpkgs.nixlore.dev>
References: <606337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606337/commits/a9694bc66422af6cae549f5d8ed65be77661c185
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adhammer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adhammer/package.nix b/pkgs/by-name/ad/adhammer/package.nix
index 5240f74b703a..702863b0c05e 100644
--- a/pkgs/by-name/ad/adhammer/package.nix
+++ b/pkgs/by-name/ad/adhammer/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adhammer";
-  version = "1.6.1";
+  version = "1.7.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "icedracon";
     repo = "adhammer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mctpdd1vMCn70e6qAZUHfMPpAT+cjTk2eeTkuUvyqsQ=";
+    hash = "sha256-9QrcLSF8L+RrP2vZK0XiYC0ZsPUiKRhA0K1tkz0oHnQ=";
   };
 
-  cargoHash = "sha256-+RSdqPXXz9ho+hgmYjAlonxA064X5y6r9swu4U8RJQE=";
+  cargoHash = "sha256-KOZbpZtxzolBfTtHfU+rthSYAkIPzRdkYDbtTnPV7KU=";
 
   nativeBuildInputs = [
     pkg-config
