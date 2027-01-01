From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minify: 2.25.0 -> 2.25.1
Date: Fri, 01 Jan 2027 21:44:14 +0000
Message-ID: <610309.patch.1b1840a80a3b@nixpkgs.nixlore.dev>
In-Reply-To: <610309@nixpkgs.nixlore.dev>
References: <610309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610309/commits/1b1840a80a3b0d8d37c390f24d9e10152ee4b432
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tdewolff/minify/releases/tag/v2.25.1

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/mi/minify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minify/package.nix b/pkgs/by-name/mi/minify/package.nix
index 663106fceff9..e894dab65ce1 100644
--- a/pkgs/by-name/mi/minify/package.nix
+++ b/pkgs/by-name/mi/minify/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "minify";
-  version = "2.25.0";
+  version = "2.25.1";
 
   src = fetchFromGitHub {
     owner = "tdewolff";
     repo = "minify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ad5FtSuiO5XYNDQzHxKVq5Mje0YQH07DHWpjHjnZlrs=";
+    hash = "sha256-hECfJVz/6wIwKqj81o1wc2v1B7C62ibN7HVwFRYaz/I=";
   };
 
   vendorHash = "sha256-enDt9HKngsTFkEjetwGhw1RqqrblQrSSOr0/p3hg83s=";
