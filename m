From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projclean: 0.9.0 -> 0.10.0
Date: Sun, 20 Dec 2026 12:53:25 +0000
Message-ID: <605059.patch.1c18cb273f10@nixpkgs.nixlore.dev>
In-Reply-To: <605059@nixpkgs.nixlore.dev>
References: <605059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605059/commits/1c18cb273f10bc61affba17ceb09beabf0dbdea8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projclean/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projclean/package.nix b/pkgs/by-name/pr/projclean/package.nix
index a6322a294b15..05e0c8307b38 100644
--- a/pkgs/by-name/pr/projclean/package.nix
+++ b/pkgs/by-name/pr/projclean/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "projclean";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "projclean";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lVXqaN8zaJ/T9ot2ONKjOJfejWjsHLNG3d3o8sdaYQM=";
+    hash = "sha256-jVOuC8TIIKr0Ns6moVl4RbUkNrEZ58RbsjuwaE7HUF0=";
   };
 
-  cargoHash = "sha256-jVONodcFCdjKOt7GkIUlWw+4yisDNJ/srqqP99gdsAc=";
+  cargoHash = "sha256-1Yls/RWmQFJc1qarzc2EngzjxdEaONw1Yd8oEzdtivo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
