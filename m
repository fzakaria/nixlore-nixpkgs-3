From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlpage: 0.47.0 -> 0.48.0
Date: Mon, 14 Dec 2026 04:18:34 +0000
Message-ID: <602178.patch.0e649cfa6d96@nixpkgs.nixlore.dev>
In-Reply-To: <602178@nixpkgs.nixlore.dev>
References: <602178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602178/commits/0e649cfa6d96b2c5108e84b7648a0dc1e8352d04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlpage/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index 6b8e980e7478..a21ed0ed9f38 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -15,20 +15,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqlpage";
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "sqlpage";
     repo = "SQLpage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RK0k0lhXagGR79FFgsH2+p58ydaMYD2yhpEKIFZQ00A=";
+    hash = "sha256-4ADAqzY68ZRvF/NU5GwTy8/YNrIdi+8Qn+HLXF+tSoo=";
   };
 
-  cargoHash = "sha256-+RMLsR7fR7K1YZSVN3VmLQUt8RLrFczRt574yvuFQcs=";
+  cargoHash = "sha256-qcbKGkKtkq54IaOK+OXYihIsT7g441x6oh73Nq9ZMqw=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-bp8+lP7cUAWf/4EieiwEryFbIBmO0AxXJvHfABruj6g=";
+    hash = "sha256-W3pJIu22SWiDARK9zxRfMoS2ud58OOfg2UlD61Nk6gE=";
   };
 
   # sqlx opens its shared in-memory database as "file:sqlx-in-memory-N" without
