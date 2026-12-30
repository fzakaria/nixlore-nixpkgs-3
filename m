From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: 1.26.7 -> 1.26.8
Date: Wed, 30 Dec 2026 11:13:41 +0000
Message-ID: <609394.patch.d90c12a6ea2f@nixpkgs.nixlore.dev>
In-Reply-To: <609394@nixpkgs.nixlore.dev>
References: <609394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609394/commits/d90c12a6ea2fa90a366874672ef59173d1ba98bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt-atlantis-config/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
index fedea7b7989d..4f58f828b636 100644
--- a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt-atlantis-config";
-  version = "1.26.7";
+  version = "1.26.8";
 
   src = fetchFromGitHub {
     owner = "dbccompany";
     repo = "terragrunt-atlantis-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dxjz4UpzAotFhLZ9zjZA5tWRmQXPDLib4aSGl1cxJMs=";
+    hash = "sha256-aZ5iojVGdSnM5ZrmnJlvRpj+IQJmy8GiJdf/jcJ317M=";
   };
 
-  vendorHash = "sha256-WuRRj57tNkuMoo3+aWSGeQGaru9ijQ4zKf9jnjYEECI=";
+  vendorHash = "sha256-qbxGDj94EuYhg97wl/jKqmWcprmLkNm5dFkMhi/iqQ8=";
 
   env.CGO_ENABLED = 0;
 
