From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] lucida-downloader: 0.10.0 -> 0.10.1
Date: Thu, 31 Dec 2026 19:51:50 +0000
Message-ID: <609932.patch.2dfe077c716e@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/2dfe077c716e1aa5c304101cd8c3a4665a1890c6
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucida-downloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
index 51aa4b6401cb..b38616177c90 100644
--- a/pkgs/by-name/lu/lucida-downloader/package.nix
+++ b/pkgs/by-name/lu/lucida-downloader/package.nix
@@ -10,18 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lucida-downloader";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "jelni";
     repo = "lucida-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OALy97PDLonwhk9SGSlrjfr1qSSQ6kxgfpWDWgJhl9Q=";
+    hash = "sha256-o+0RlhB52ucb4FJ+9Ys4SBtUM3xOV9AbCAgN2dIIpt8=";
   };
 
   passthru.updateScript = nix-update-script { };
 
-  cargoHash = "sha256-ndm66VMnGeIitDKslsIq8C5H3x6bgV6BuG1DYXHeVv8=";
+  cargoHash = "sha256-d+qcemalUNytMlj7ynbMccv7EcLyJicrcSa8gfC6DyI=";
 
   nativeBuildInputs = [
     installShellFiles
