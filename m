From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmetrics: 1.20.0 -> 1.20.1
Date: Thu, 31 Dec 2026 14:29:14 +0000
Message-ID: <609845.patch.34e33702117d@nixpkgs.nixlore.dev>
In-Reply-To: <609845@nixpkgs.nixlore.dev>
References: <609845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609845/commits/34e33702117dd6f32470466d4f9e64d68f14f968
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgmetrics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgmetrics/package.nix b/pkgs/by-name/pg/pgmetrics/package.nix
index 66c361ed9a21..481dfb855df2 100644
--- a/pkgs/by-name/pg/pgmetrics/package.nix
+++ b/pkgs/by-name/pg/pgmetrics/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgmetrics";
-  version = "1.20.0";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "rapidloop";
     repo = "pgmetrics";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dL3nGixMr72CSVdxjxwNJux7x4R9jMsF2eDJF0TicrA=";
+    sha256 = "sha256-tKVl2Clvc8MC8MTxk0/XL5tSzKkeO1FgciPbDip9pQg=";
   };
 
-  vendorHash = "sha256-kMpnxaVUtkjQLfRjZo1UIfn8ZBlaQpgYR+OxKbNyMcM=";
+  vendorHash = "sha256-BawVzTRDAjNlLvuy4rGPhveSai95H3+vciS+pHU2imw=";
 
   doCheck = false;
 
