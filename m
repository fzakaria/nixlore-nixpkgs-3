From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqlite: 10.9.1 -> 10.10.2
Date: Mon, 21 Dec 2026 04:51:05 +0000
Message-ID: <605341.patch.c20f8d67b357@nixpkgs.nixlore.dev>
In-Reply-To: <605341@nixpkgs.nixlore.dev>
References: <605341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605341/commits/c20f8d67b3573ae91ac6455cd9ec81857ef113ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqlite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index 63caf36177d4..28f077ed64c5 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -14,16 +14,16 @@ buildGo127Module (
     __structuredAttrs = true;
 
     pname = "rqlite";
-    version = "10.9.1";
+    version = "10.10.2";
 
     src = fetchFromGitHub {
       owner = "rqlite";
       repo = "rqlite";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-74i8dbOdrSSU2OrHqYIr2p+ptN4Nqhfcl88agoN34R0=";
+      hash = "sha256-WH9c7zMAkmAznvY/B79nNBQ29jZcesyyhbGGO8mWPo8=";
     };
 
-    vendorHash = "sha256-A4v0lzNRJSk5GX1Bti7fnDMATcvhNoVBFNfFPz0ACoQ=";
+    vendorHash = "sha256-Gczo8uSKiClOwIjg+3rDkqz4Raljy8wyb4bTegKZZ5I=";
 
     subPackages = [
       "cmd/rqlite"
