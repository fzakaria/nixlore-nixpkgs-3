From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opa-envoy-plugin: 1.23.0-envoy-1 -> 1.23.3-envoy
Date: Thu, 24 Dec 2026 10:41:03 +0000
Message-ID: <606848.patch.0d8d1b6b30c9@nixpkgs.nixlore.dev>
In-Reply-To: <606848@nixpkgs.nixlore.dev>
References: <606848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606848/commits/0d8d1b6b30c9582b98275a44d11cc08b6d6e9204
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opa-envoy-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
index a4479ef76615..bff928385a68 100644
--- a/pkgs/by-name/op/opa-envoy-plugin/package.nix
+++ b/pkgs/by-name/op/opa-envoy-plugin/package.nix
@@ -14,16 +14,16 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "opa-envoy-plugin";
-  version = "1.23.0-envoy-1";
+  version = "1.23.3-envoy";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa-envoy-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UYMCt94cmLjIbElzUdh8jz0Ule29cv3D8CVmyCxfdak=";
+    hash = "sha256-Xi4n1qdQ1HcmA9TODjyLbXF8Nm5S7pGTu0pqvRUpSEU=";
   };
 
-  vendorHash = "sha256-ZX5Ur7af7jTU1X3KzDqt4JlpPesF6eF/XsPOzcLRIYM=";
+  vendorHash = "sha256-QKWMWgZWdIoqLDigBtznWoJ7BZ9R6MUquN0bM2fLDWA=";
 
   nativeBuildInputs = [ installShellFiles ];
 
