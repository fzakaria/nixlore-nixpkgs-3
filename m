From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyssh: 20261101 -> 20261229
Date: Fri, 01 Jan 2027 23:04:30 +0000
Message-ID: <610347.patch.2f48bfd5bf2c@nixpkgs.nixlore.dev>
In-Reply-To: <610347@nixpkgs.nixlore.dev>
References: <610347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610347/commits/2f48bfd5bf2c99cfeecfd529603a870283808320
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyssh/package.nix b/pkgs/by-name/ti/tinyssh/package.nix
index e9ac5b79df28..3e678f5d002f 100644
--- a/pkgs/by-name/ti/tinyssh/package.nix
+++ b/pkgs/by-name/ti/tinyssh/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyssh";
-  version = "20261101";
+  version = "20261229";
 
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "tinyssh";
     tag = finalAttrs.version;
-    hash = "sha256-srsuaJ6dzLGseENI+u4B+c5uLbrwgW+v6DSVCojhxUU=";
+    hash = "sha256-RdnyGgJD7dqNX030Llk0idE28d28zDyFFs6YvGB9lXo=";
   };
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
