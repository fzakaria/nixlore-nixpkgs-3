From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.google: 0.7.2 -> 0.8.0
Date: Mon, 14 Dec 2026 19:12:59 +0000
Message-ID: <602432.patch.127911cc5753@nixpkgs.nixlore.dev>
In-Reply-To: <602432@nixpkgs.nixlore.dev>
References: <602432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602432/commits/127911cc5753d71daf017c6e0e930469ad8f7759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index fe055053ab2a..b79de9be72cf 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -62,12 +62,12 @@ in
 
   google = buildStyle rec {
     name = "Google";
-    version = "0.7.2";
+    version = "0.8.0";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "Google";
       rev = "v${version}";
-      hash = "sha256-KYnVm9LthNrcPBRUYzIAptyBPP4FXbeAIYiajdBUB6Y=";
+      hash = "sha256-QRiinNkdSDs0eSiF29oLqICS1V9LSbpovWZgHx9N8Ro=";
     };
     meta = {
       description = "Vale-compatible implementation of the Google Developer Documentation Style Guide";
