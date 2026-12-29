From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespeed-cli: 1.0.15 -> 1.0.16
Date: Tue, 29 Dec 2026 07:55:59 +0000
Message-ID: <608837.patch.8fe25654d056@nixpkgs.nixlore.dev>
In-Reply-To: <608837@nixpkgs.nixlore.dev>
References: <608837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608837/commits/8fe25654d05690eaef476faeca346ab8e6c6bc23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librespeed-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librespeed-cli/package.nix b/pkgs/by-name/li/librespeed-cli/package.nix
index f4cd8da637b6..50e42241a679 100644
--- a/pkgs/by-name/li/librespeed-cli/package.nix
+++ b/pkgs/by-name/li/librespeed-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "librespeed-cli";
-  version = "1.0.15";
+  version = "1.0.16";
 
   src = fetchFromGitHub {
     owner = "librespeed";
     repo = "speedtest-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M+N3CAFSamWrkZEn8OO0nyg90R6LhG1t5cITpG9aiz4=";
+    hash = "sha256-6qXjmvFuRuoj44x1vbp8zYflOLk9OZ7VBS0ckY4cVjs=";
   };
 
-  vendorHash = "sha256-uZnp8oItVqPv3Uw2gO/DVl1nCra+trnkqMk/3pdwFQw=";
+  vendorHash = "sha256-DLDaQx2tpoeAMdh5CyPOj5WL9sItHnzHAcDM74zhpWc=";
 
   # Tests have additional requirements
   doCheck = false;
