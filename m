From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: 1.26.5 -> 1.26.7
Date: Fri, 18 Dec 2026 05:13:29 +0000
Message-ID: <604067.patch.2d49080f8297@nixpkgs.nixlore.dev>
In-Reply-To: <604067@nixpkgs.nixlore.dev>
References: <604067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604067/commits/2d49080f829722ba9be5db268d313f0b0070435b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt-atlantis-config/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
index 8636f26f675e..fedea7b7989d 100644
--- a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt-atlantis-config";
-  version = "1.26.5";
+  version = "1.26.7";
 
   src = fetchFromGitHub {
     owner = "dbccompany";
     repo = "terragrunt-atlantis-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/VsFs0u38xKrV6SEpINnUwInvQycyVmKn58kbSGhobA=";
+    hash = "sha256-Dxjz4UpzAotFhLZ9zjZA5tWRmQXPDLib4aSGl1cxJMs=";
   };
 
-  vendorHash = "sha256-K+K0PhgD+TnyNt0LkTu8DhbFlsDwb6QDzq+GU6u3bhw=";
+  vendorHash = "sha256-WuRRj57tNkuMoo3+aWSGeQGaru9ijQ4zKf9jnjYEECI=";
 
   env.CGO_ENABLED = 0;
 
