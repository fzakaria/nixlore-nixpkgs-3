From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.72.0 -> 0.75.2
Date: Thu, 17 Dec 2026 04:36:49 +0000
Message-ID: <603507.patch.942c9e4166c2@nixpkgs.nixlore.dev>
In-Reply-To: <603507@nixpkgs.nixlore.dev>
References: <603507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603507/commits/942c9e4166c2b59b019474f89173304107b48de4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-space-program/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index e2fd045940ff..0b6687c1ab09 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.72.0";
+  version = "0.75.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A2YnVGZgZy4tsTYx4xEHwOeO3Gjk+9DKacg0Hyq9+3I=";
+    hash = "sha256-fEATKIM65qYSR7ODNd6eq5kY8ZH3ADWXSyLbkGTXdcE=";
   };
 
   vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
