From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.31 -> 8.1.32
Date: Mon, 21 Dec 2026 17:38:52 +0000
Message-ID: <605625.patch.b7754fc3bd0a@nixpkgs.nixlore.dev>
In-Reply-To: <605625@nixpkgs.nixlore.dev>
References: <605625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605625/commits/b7754fc3bd0aa5c46e80b7d1ffa19d7dd4dbd8b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.1.32

(cherry picked from commit df8e81244eb39e6b1caeb2d610989c35e379ab2d)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index c6192977f655..f1b38c21325e 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.31";
+  version = "8.1.32";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EHuL/g21TV6mA7b0eg1PaEAasC4A1mAW2P8hlmHYWGM=";
+    hash = "sha256-KCVSZbHo7H6nFN/9H/Zmtxz3MkNwEvABeA3QoDubkz8=";
   };
 
   vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
