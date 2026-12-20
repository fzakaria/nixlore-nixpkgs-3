From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.alex: 0.3.0 -> 0.3.1
Date: Sun, 20 Dec 2026 14:06:49 +0000
Message-ID: <605076.patch.de6e9d9b1ef9@nixpkgs.nixlore.dev>
In-Reply-To: <605076@nixpkgs.nixlore.dev>
References: <605076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605076/commits/de6e9d9b1ef9a194c977fc91eeef9f84efe05235
X-GitHub-Login: r-ryantm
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
