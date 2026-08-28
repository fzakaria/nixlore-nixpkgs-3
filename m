From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] vimPlugins.debugprint-nvim: 7.1.1 -> 7.3.0
Date: Fri, 28 Aug 2026 20:54:36 +0000
Message-ID: <557507.patch.035e27fdfb20@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/035e27fdfb200ee1765bf65cd1f20d1659fb6e84
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205436.f7NlAw3AUN4bV4yB77BZkbhEDrQygewQJxP_r21Pa1o@z>

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2302a033b0e5..75940f8e5101 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4830,12 +4830,12 @@ final: prev: {
 
   debugprint-nvim = buildVimPlugin {
     pname = "debugprint.nvim";
-    version = "7.1.1";
+    version = "7.3.0";
     src = fetchFromGitHub {
       owner = "andrewferrier";
       repo = "debugprint.nvim";
-      tag = "v7.1.1";
-      hash = "sha256-IKIl4Hg/fCwBlm3kc9MC6M7uZYvbRkvRrtHRe5U5/9c=";
+      tag = "v7.3.0";
+      hash = "sha256-rE1Y1R7ygcMbOlTtuL7HtIAf0vA8EShanwmanD8Roqs=";
     };
     meta.homepage = "https://github.com/andrewferrier/debugprint.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
