From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuum: 0.27.4 -> 0.27.5
Date: Mon, 21 Dec 2026 16:33:57 +0000
Message-ID: <605606.patch.59e3a43bd8ea@nixpkgs.nixlore.dev>
In-Reply-To: <605606@nixpkgs.nixlore.dev>
References: <605606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605606/commits/59e3a43bd8ea962892e7cfb0c00b4122a7342060
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docuum/package.nix b/pkgs/by-name/do/docuum/package.nix
index af94018b48ea..61f38ffd5e76 100644
--- a/pkgs/by-name/do/docuum/package.nix
+++ b/pkgs/by-name/do/docuum/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "docuum";
-  version = "0.27.4";
+  version = "0.27.5";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "docuum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iPQdYOX4Unm8j3yJTNVR15WtNJbh3xVj17yaeknUins=";
+    hash = "sha256-kByx1RrWTHxpObGUzuI3aSR0HoJJenOYOyeg9QEVa8I=";
   };
 
-  cargoHash = "sha256-D9vrsR6B20yq7tqDvfzfV1fn6Fr8xIkzZmKo37yTyTs=";
+  cargoHash = "sha256-D87DaAiF8XP/fZZSxIVZenyxxja6jb6FGmix2B1I57U=";
 
   checkFlags = [
     # fails, no idea why
