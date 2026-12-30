From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.17.0 -> 3.2.0
Date: Wed, 30 Dec 2026 05:09:54 +0000
Message-ID: <609287.patch.a764ec18923b@nixpkgs.nixlore.dev>
In-Reply-To: <609287@nixpkgs.nixlore.dev>
References: <609287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609287/commits/a764ec18923b50ef169d1d6151d2464a1e52e85c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230050954.1q7iD0NqpWCZbVHXOu9a8EipE5l2mOLNEOcWJBE44B8@z>

---
 pkgs/by-name/wa/wails/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index 7d1417af98a8..78661356f52e 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -15,7 +15,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "wails";
-  version = "2.17.0";
+  version = "3.2.0";
 
   __structuredAttrs = true;
 
@@ -23,12 +23,12 @@ buildGoModule (finalAttrs: {
     owner = "wailsapp";
     repo = "wails";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gSrPSDb6yYNbOyN+RDJPx7a/RDAdu6oyuo+spyaXgD8=";
+    hash = "sha256-DA8xL6wm2kWY/cTBF7yXeHMz7nQHreiED0DrmyeZ4gc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/v2";
 
-  vendorHash = "sha256-qFipvf5BTk+wxqZ7PHzzM/vyrx0NsJQLYn6wOXmeHQQ=";
+  vendorHash = "sha256-jvj8M8bXcxyOkoxfnYaTuG7Zk7+O6f1mdnpws2AHvto=";
 
   proxyVendor = true;
 
