From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] vimPlugins.copilot-lua: 3.2.9 -> 3.2.10
Date: Mon, 14 Dec 2026 17:15:58 +0000
Message-ID: <602402.patch.78c7f17812fb@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/78c7f17812fb531dc36d0e180d1ae00ca6ccd992
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zbirenbaum/copilot.lua/releases/tag/v3.2.10
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index dfdae076dbfc..41a63dfb627d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4172,12 +4172,12 @@ final: prev: {
 
   copilot-lua = buildVimPlugin {
     pname = "copilot.lua";
-    version = "3.2.9";
+    version = "3.2.10";
     src = fetchFromGitHub {
       owner = "zbirenbaum";
       repo = "copilot.lua";
-      tag = "v3.2.9";
-      hash = "sha256-NfM9+ZyiaAooZioddyRp5hCWRywMgpL6oSag72zF9l8=";
+      tag = "v3.2.10";
+      hash = "sha256-RP2xSC8j1sYH9P6MX0YKje+3DnKXc7mH+/CZ2bi+5/k=";
     };
     meta.homepage = "https://github.com/zbirenbaum/copilot.lua/";
     meta.license = getLicenseFromSpdxId "MIT";
