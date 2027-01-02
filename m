From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_exporter: 1.6.1 -> 1.8.0
Date: Sat, 02 Jan 2027 05:56:18 +0000
Message-ID: <610445.patch.787bf0e5c55a@nixpkgs.nixlore.dev>
In-Reply-To: <610445@nixpkgs.nixlore.dev>
References: <610445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610445/commits/787bf0e5c55abc70a0770deaf9a777681886b6a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pg_exporter/package.nix b/pkgs/by-name/pg/pg_exporter/package.nix
index 369dbe47e3df..34162630c961 100644
--- a/pkgs/by-name/pg/pg_exporter/package.nix
+++ b/pkgs/by-name/pg/pg_exporter/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "pg_exporter";
-  version = "1.6.1";
+  version = "1.8.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "pg_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yd0KYKGzp0A+KKMKK6k8O3wIIhgyyVjGzX9CZE31P+w=";
+    hash = "sha256-gECQCzEe89XNMVZ/xWjdgjVtX8NyTXz1uAYNp4W98dg=";
   };
 
-  vendorHash = "sha256-FM9B5Dq98TmDbt7UbWWK55DphLdw+hcMIb1QFPGN5kg=";
+  vendorHash = "sha256-Ixg+JOu2MEtG2mdSq/iyZ0QJSyQCRtFk9ssgGLw2Pww=";
 
   env.CGO_ENABLED = 0;
 
