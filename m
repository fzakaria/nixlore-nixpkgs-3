From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.alex: 0.3.1 -> 0.3.2
Date: Sat, 02 Jan 2027 03:23:38 +0000
Message-ID: <610412.patch.ba0ed67f8eb5@nixpkgs.nixlore.dev>
In-Reply-To: <610412@nixpkgs.nixlore.dev>
References: <610412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610412/commits/ba0ed67f8eb5ab1e5202653e96fcee629f731b8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index d9b878cb5b51..ecba29e95db7 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -46,12 +46,12 @@ in
 {
   alex = buildStyle rec {
     name = "alex";
-    version = "0.3.1";
+    version = "0.3.2";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "alex";
       rev = "v${version}";
-      hash = "sha256-f00U01wEruK+2Da30vytgCcqk6GDzK+21cLwWy43JGI=";
+      hash = "sha256-yNjbETB3BtumDY7YIe5kboTJA1CkmNr1t85biNZ3IAs=";
     };
     meta = {
       description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
