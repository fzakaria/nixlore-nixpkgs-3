From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/54] vimPlugins.url-open: 2.12.0 -> 2.13.0
Date: Mon, 21 Dec 2026 11:44:56 +0000
Message-ID: <605465.patch.ccba718fb5f5@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/ccba718fb5f58e322a0c16a0282e377a59b320c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sontungexpt/url-open/releases/tag/v2.13.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0e7fbdb22d3d..107fb70888c1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19052,12 +19052,12 @@ final: prev: {
 
   url-open = buildVimPlugin {
     pname = "url-open";
-    version = "2.12.0";
+    version = "2.13.0";
     src = fetchFromGitHub {
       owner = "sontungexpt";
       repo = "url-open";
-      tag = "v2.12.0";
-      hash = "sha256-fyahXAUcOOhZ8IbdxozZHvoZMtrUe3FTOx/x+AuM8zw=";
+      tag = "v2.13.0";
+      hash = "sha256-CLdO6nA2MsVzmU1Zu9qJ/ZtsABMO4aWFChorLGCmXXI=";
     };
     meta.homepage = "https://github.com/sontungexpt/url-open/";
     meta.license = getLicenseFromSpdxId "MIT";
