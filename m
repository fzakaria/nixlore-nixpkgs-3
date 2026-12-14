From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] vimPlugins.url-open: 2.11.0 -> 2.12.0
Date: Mon, 14 Dec 2026 17:16:03 +0000
Message-ID: <602402.patch.e371fe513275@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/e371fe513275c161afcb27b87fe4d8287f4f272e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sontungexpt/url-open/releases/tag/v2.12.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5fa99bd7bc2e..aaccd1440c48 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19024,12 +19024,12 @@ final: prev: {
 
   url-open = buildVimPlugin {
     pname = "url-open";
-    version = "2.11.0";
+    version = "2.12.0";
     src = fetchFromGitHub {
       owner = "sontungexpt";
       repo = "url-open";
-      tag = "v2.11.0";
-      hash = "sha256-Z9DLcg1uNiYe7xqbUOIB50Vp3DAoVm9mws9G4xFVnpc=";
+      tag = "v2.12.0";
+      hash = "sha256-fyahXAUcOOhZ8IbdxozZHvoZMtrUe3FTOx/x+AuM8zw=";
     };
     meta.homepage = "https://github.com/sontungexpt/url-open/";
     meta.license = getLicenseFromSpdxId "MIT";
