From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: 0.17.0 -> 0.17.2
Date: Tue, 22 Dec 2026 10:40:47 +0000
Message-ID: <605942.patch.b94e5db056c5@nixpkgs.nixlore.dev>
In-Reply-To: <605942@nixpkgs.nixlore.dev>
References: <605942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605942/commits/b94e5db056c58489cd99f3a60680ba1715affdaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
index 76945a3ab16e..897f016654b5 100644
--- a/pkgs/by-name/md/mdschema/package.nix
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdschema";
-  version = "0.17.0";
+  version = "0.17.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jackchuka";
     repo = "mdschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S+3ccTwzhTXazx6EGF5qsAFHuNKNmNxxhXdPoL+rwvY=";
+    hash = "sha256-s0jphiQEa8WcchwhYhsnKlmjE4DeJR0Y5C12MX0Ni/c=";
   };
 
-  vendorHash = "sha256-1aTJ1KYUnJLMnrwvKkH09deE3qJv0wuzGw2tagqBYoo=";
+  vendorHash = "sha256-+Q3vXeeh/a+oFV1IM0cowo7bZ5F3mGRImiSqEvLPHaE=";
 
   ldflags = [
     "-s"
