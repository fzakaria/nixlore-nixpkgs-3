From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hclfmt: 2.25.0 -> 2.26.0
Date: Wed, 16 Dec 2026 20:40:07 +0000
Message-ID: <603401.patch.cb4b58e048f2@nixpkgs.nixlore.dev>
In-Reply-To: <603401@nixpkgs.nixlore.dev>
References: <603401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603401/commits/cb4b58e048f2b72adc3a7349672c3986c863ea37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216204007.RLltzE4opTijN1jMzqw5Km3AGQQzXQK7_PqIxIuJQZk@z>

---
 pkgs/by-name/hc/hclfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hc/hclfmt/package.nix b/pkgs/by-name/hc/hclfmt/package.nix
index 2947d227ad5b..07533f64bb5f 100644
--- a/pkgs/by-name/hc/hclfmt/package.nix
+++ b/pkgs/by-name/hc/hclfmt/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hclfmt";
-  version = "2.25.0";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "hcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WV97PYO91jpJiSmHqc9/IB4fM0tKBNZlWBntDm6CTeo=";
+    hash = "sha256-Nw8Lw+iDc4jsqy4aV8D9oQqIzam0r+qQPmuZLmSfbHU=";
   };
 
   vendorHash = "sha256-cGadewSXa5fP2cOl1FUT94Gh+f+Wxnbz8j0QQs0FLBI=";
