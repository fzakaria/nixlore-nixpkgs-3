From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] vimPlugins.no-neck-pain-nvim: 3.0.8 -> 3.0.9
Date: Mon, 28 Dec 2026 11:33:13 +0000
Message-ID: <608427.patch.04f2cea8b3c5@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/04f2cea8b3c5da881cecc83f490e5e4505731b84
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shortcuts/no-neck-pain.nvim/releases/tag/v3.0.9
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 889aa5a65437..3f42432c5412 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12411,12 +12411,12 @@ final: prev: {
 
   no-neck-pain-nvim = buildVimPlugin {
     pname = "no-neck-pain.nvim";
-    version = "3.0.8";
+    version = "3.0.9";
     src = fetchFromGitHub {
       owner = "shortcuts";
       repo = "no-neck-pain.nvim";
-      tag = "v3.0.8";
-      hash = "sha256-30/r9eK124Q85sX3TR8p03pXpXVoGnRpwsKvojHf2Ww=";
+      tag = "v3.0.9";
+      hash = "sha256-Y7xG+mS67NIqORHXkcMYacS6g9upEFhrc/lWp+YYnLE=";
     };
     meta.homepage = "https://github.com/shortcuts/no-neck-pain.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
