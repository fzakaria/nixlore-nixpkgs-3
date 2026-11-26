From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] unfold: 1.0.4 -> 1.0.5
Date: Thu, 26 Nov 2026 14:40:29 +0000
Message-ID: <593662.patch.aa6337ca3ed4@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/aa6337ca3ed4d77fb272eee3a72eb8224312838c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144029.nmUySShGrdvtbL55vFI1vPVfljrcX9rL7c1aMTKATH0@z>

---
 pkgs/by-name/un/unfold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
index 1b7b20ad08a0..5a80e331b362 100644
--- a/pkgs/by-name/un/unfold/package.nix
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unfold";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "unfold";
     tag = finalAttrs.version;
-    hash = "sha256-IxlLMShhIICQvMEmCaFOl/v6zHJLTjtsSsiNyyyMe0o=";
+    hash = "sha256-f8NRlra52qp0+Qm6BEt++p2OyYt8Aw70r4HlZl2+O8I=";
   };
 
   strictDeps = true;
