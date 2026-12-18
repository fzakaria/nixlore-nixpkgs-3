From: "Marios Fakiolas" <m.fakiolas@hotmail.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pq-doctor: 0.53.0
Date: Fri, 18 Dec 2026 16:20:40 +0000
Message-ID: <604279.patch.d6942b2426a3@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279/commits/d6942b2426a37dc52102802b2eb37d6064a72bdd
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162040.R_PMBWL7T4123yyPb1PZQte7gJBbdnBPXVwkriDcO2Y@z>

---
 pkgs/by-name/pq/pq-doctor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pq-doctor/package.nix b/pkgs/by-name/pq/pq-doctor/package.nix
index 5de610315911..02f8b56b396c 100644
--- a/pkgs/by-name/pq/pq-doctor/package.nix
+++ b/pkgs/by-name/pq/pq-doctor/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pq-doctor";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "fakiolinho";
     repo = "pq-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u58owXy7XKT08RwN9xXCKJ5XPisBcl0cw1C121/lxs8=";
+    hash = "sha256-Vt+luI+chSw0Oi7D6DS3b779emi1Pe62NzMR6sSwaac=";
   };
 
-  cargoHash = "sha256-XH7Y4lr2Jz0Im4eXCtwQjzc3BUVsXBQnZ2G4mCGneEE=";
+  cargoHash = "sha256-sVpozrIYVqnsCwRJAZ9wIX8fLJTSLUsyZerhAjKE7g4=";
 
   __structuredAttrs = true;
 
