From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-grip: 0.10.0 -> 0.12.0
Date: Thu, 29 Oct 2026 17:41:17 +0000
Message-ID: <580605.patch.80c616a4caa2@nixpkgs.nixlore.dev>
In-Reply-To: <580605@nixpkgs.nixlore.dev>
References: <580605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580605/commits/80c616a4caa23eb6439b7d3f8f0077b8a68d0b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-grip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-grip/package.nix b/pkgs/by-name/go/go-grip/package.nix
index c42c1ec987ad..9859301414fd 100644
--- a/pkgs/by-name/go/go-grip/package.nix
+++ b/pkgs/by-name/go/go-grip/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "go-grip";
-  version = "0.10.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "chrishrb";
     repo = "go-grip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xi9h9sykuhL2Wh08zhwE1ZT1ncd6GCmQF6uuLU0vpCI=";
+    hash = "sha256-h9ai0KIRu01o/b8G9jbnhWi18Dj9s1eTIZez8Drh6aA=";
   };
 
-  vendorHash = "sha256-QsLiCsFY6nI85jsEZtAgmObEKpBSZWhzZk+TlukM8JU=";
+  vendorHash = "sha256-jIc4OjBIpJJQ32zhStQVoB0N5estTSLO8cpg3ebV0zI=";
 
   meta = {
     description = "Preview Markdown files locally before committing them";
