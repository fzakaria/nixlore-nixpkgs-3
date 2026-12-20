From: "phuclee" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mise: 2026.12.14 -> 2027.1.1
Date: Sun, 20 Dec 2026 18:13:11 +0000
Message-ID: <605148.patch.f78ea15f32c8@nixpkgs.nixlore.dev>
In-Reply-To: <605148@nixpkgs.nixlore.dev>
References: <605148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605148/commits/f78ea15f32c86f1100adf9e6d6b0625682d08223
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex
---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index a3bb30689422..48b9176412e1 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.12.14";
+  version = "2027.1.1";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zBmhRDnpW9X7lkArPlDBb3zQTD6j+UNNiajjQoatVpU=";
+    hash = "sha256-75xkzS2k98tyicmEAb7FNFpVrRZP06kZHKJRg+Tio4A=";
   };
 
-  cargoHash = "sha256-cDW2pkkfT/jGCIxgpEv+yxN3Jw5uNi+rZuAkxKRW1Ts=";
+  cargoHash = "sha256-GBelmeQ0XhTxzeuZhzukFpWi/OgwoWQkVlZvUzN+65Q=";
 
   # https://github.com/jdx/mise/issues/16409
   buildNoDefaultFeatures = stdenv.hostPlatform.isDarwin;
