From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gelly: 2.1.0 -> 2.2.0
Date: Tue, 15 Dec 2026 07:25:15 +0000
Message-ID: <602663.patch.f8bd5b02a178@nixpkgs.nixlore.dev>
In-Reply-To: <602663@nixpkgs.nixlore.dev>
References: <602663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602663/commits/f8bd5b02a178fffcebb403e37d5271dc9624c150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gelly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
index 509d5c18c4f1..e4df49e66081 100644
--- a/pkgs/by-name/ge/gelly/package.nix
+++ b/pkgs/by-name/ge/gelly/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gelly";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "Fingel";
     repo = "gelly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Ll050YjLhAlyI3PWWcsfwFGu/sVUBuAlKTQtjnuNNI=";
+    hash = "sha256-q5QNzux8hnQRFSAIWQMF5J8ufn5NRnigjUnGmFIkvAM=";
   };
 
-  cargoHash = "sha256-RriOMEaidIIY61ORys2/AQh4Nx+ri6VpQqBTEHAPpqw=";
+  cargoHash = "sha256-l6rhqza01vOU+ioQbCvNUKaFpjN4IEHrSconRzpHurM=";
 
   nativeBuildInputs = [
     pkg-config
