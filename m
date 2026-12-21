From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet-bundler: 0.6.0 -> 0.6.1
Date: Mon, 21 Dec 2026 14:26:27 +0000
Message-ID: <605562.patch.4f95c79aa7df@nixpkgs.nixlore.dev>
In-Reply-To: <605562@nixpkgs.nixlore.dev>
References: <605562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605562/commits/4f95c79aa7dff423a96c421b4f59dd1fc3d5f7fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonnet-bundler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/jsonnet-bundler/package.nix b/pkgs/by-name/js/jsonnet-bundler/package.nix
index b7a4fb29fb69..994fe56e5f2d 100644
--- a/pkgs/by-name/js/jsonnet-bundler/package.nix
+++ b/pkgs/by-name/js/jsonnet-bundler/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "jsonnet-bundler";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "jsonnet-bundler";
     repo = "jsonnet-bundler";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VaYfjDSDst1joN2MnDVdz9SGGMamhYxfNM/a2mJf8Lo=";
+    hash = "sha256-l6xPZOlTzAlCpllaBlM3GF60ivwOz3o/JCOuxpDKATg=";
   };
 
   vendorHash = null;
