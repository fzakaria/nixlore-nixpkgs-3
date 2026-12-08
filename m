From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-olm: 1.10.2 -> 1.12.0
Date: Tue, 08 Dec 2026 00:36:14 +0000
Message-ID: <599030.patch.aadf532218f2@nixpkgs.nixlore.dev>
In-Reply-To: <599030@nixpkgs.nixlore.dev>
References: <599030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599030/commits/aadf532218f29c78a65c33657fc2fa61b864a017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-olm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
index 970518528ba8..1b2b87a1b1d2 100644
--- a/pkgs/by-name/fo/fosrl-olm/package.nix
+++ b/pkgs/by-name/fo/fosrl-olm/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "olm";
-  version = "1.10.2";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "olm";
     tag = finalAttrs.version;
-    hash = "sha256-Ggf0OJc0NECrWELIQqROEBfwINxNGVfXqeJya5js1Fc=";
+    hash = "sha256-NwQGsbfVU98W4V4yH2eryuzVHil/JNrwVK7B6mzaSWs=";
   };
 
-  vendorHash = "sha256-Ep4aowzqaD9vZ9rObXZEtUSWpuzxEyonlOC8p8g5HhY=";
+  vendorHash = "sha256-R6buFTplH1gz8xVcT89tmoTc6zPxtoFYLR/RNMYXF9g=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
