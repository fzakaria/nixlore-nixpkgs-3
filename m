From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmetrics: 1.19.1 -> 1.20.0
Date: Tue, 15 Dec 2026 11:53:53 +0000
Message-ID: <602739.patch.76b606f6c79c@nixpkgs.nixlore.dev>
In-Reply-To: <602739@nixpkgs.nixlore.dev>
References: <602739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602739/commits/76b606f6c79c425155ff1a045c73a601998caf42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgmetrics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgmetrics/package.nix b/pkgs/by-name/pg/pgmetrics/package.nix
index 1cb1dad1539c..66c361ed9a21 100644
--- a/pkgs/by-name/pg/pgmetrics/package.nix
+++ b/pkgs/by-name/pg/pgmetrics/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgmetrics";
-  version = "1.19.1";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "rapidloop";
     repo = "pgmetrics";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-IwPWhH55GvquVsHswy9p+V6U23UEzYFsPqInqdx6LnI=";
+    sha256 = "sha256-dL3nGixMr72CSVdxjxwNJux7x4R9jMsF2eDJF0TicrA=";
   };
 
-  vendorHash = "sha256-20e4fE30DZMYOSlvhBPJLD5HoCe712NUONnJsvbfQ9g=";
+  vendorHash = "sha256-kMpnxaVUtkjQLfRjZo1UIfn8ZBlaQpgYR+OxKbNyMcM=";
 
   doCheck = false;
 
