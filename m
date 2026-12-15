From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: 2.14.3 -> 2.14.4
Date: Tue, 15 Dec 2026 19:16:45 +0000
Message-ID: <602912.patch.a3e116b66884@nixpkgs.nixlore.dev>
In-Reply-To: <602912@nixpkgs.nixlore.dev>
References: <602912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602912/commits/a3e116b66884c9d27a8074b58ebe878913c856a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index 07e351401e3c..0f27a35a9c1e 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mongosh";
-  version = "2.14.3";
+  version = "2.14.4";
 
   src = fetchFromGitHub {
     owner = "mongodb-js";
     repo = "mongosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R0Sg/eTvGerplP13+O4vc81ShYBHk9/4EZNW37HtIPk=";
+    hash = "sha256-/RZ5h9QYkN+wxgtzUV4CpyZJPzDaHH1XWA7nZoZDJss=";
   };
 
-  npmDepsHash = "sha256-+qiUNZLPu34/4wDTA6DEMtNOYxWCN3k+DMcitu+XdT0=";
+  npmDepsHash = "sha256-/luU19c5cOIPbYwqXa64wLEIW82RWKlTQ6UMDmnD3ZU=";
 
   postPatch = ''
     # Disable telemetry by default; users can still opt in via enableTelemetry().
