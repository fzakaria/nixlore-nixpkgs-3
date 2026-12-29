From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proto: 0.64.0 -> 0.65.2
Date: Tue, 29 Dec 2026 05:04:29 +0000
Message-ID: <608809.patch.af7a82ca7eb0@nixpkgs.nixlore.dev>
In-Reply-To: <608809@nixpkgs.nixlore.dev>
References: <608809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608809/commits/af7a82ca7eb02ae3ec398e7096afba25ec335c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
index 8353bd3f0d40..0aac52031112 100644
--- a/pkgs/by-name/pr/proto/package.nix
+++ b/pkgs/by-name/pr/proto/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proto";
-  version = "0.64.0";
+  version = "0.65.2";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "proto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XnydyEquTRxCMq8fCkddMwg3ZJrrqPOSFF/eU3iSAQQ=";
+    hash = "sha256-DhtYzdq5bN6Z+RKGAjgWc8FksdYHnIQ3qfOhbnc0Mjo=";
   };
 
-  cargoHash = "sha256-oz2VEsq0ZMSVIFhlsI9v5sobptLJnVucNfqk+vRDmlU=";
+  cargoHash = "sha256-xvR7c/m5S7j7D8WTOPxH2gbAJnYL0BOhzgS4G+RR62E=";
 
   buildInputs = [
     aws-lc
