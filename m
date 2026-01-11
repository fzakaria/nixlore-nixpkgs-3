From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] valeStyles.alex: 0.3.0 -> 0.3.1
Date: Sun, 11 Jan 2026 05:17:31 +0000
Message-ID: <478929.patch.5c57e3cef5c4@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5c57e3cef5c48f84c9ad9e316977f64ef3cc358c
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 9189100aac25..d9b878cb5b51 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -46,12 +46,12 @@ in
 {
   alex = buildStyle rec {
     name = "alex";
-    version = "0.3.0";
+    version = "0.3.1";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "alex";
       rev = "v${version}";
-      hash = "sha256-mCkk50GwmiI4mVClWWCSMj/e3IBKOBej5tUDi2UG6U8=";
+      hash = "sha256-f00U01wEruK+2Da30vytgCcqk6GDzK+21cLwWy43JGI=";
     };
     meta = {
       description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
