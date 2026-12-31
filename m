From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spicetify-cli: 2.46.7 -> 2.47.0
Date: Thu, 31 Dec 2026 03:50:55 +0000
Message-ID: <609703.patch.ac747d5ae6d3@nixpkgs.nixlore.dev>
In-Reply-To: <609703@nixpkgs.nixlore.dev>
References: <609703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609703/commits/ac747d5ae6d31752bece38edb14d35fcf36485ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicetify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
index 657072758e2c..474af82e934c 100644
--- a/pkgs/by-name/sp/spicetify-cli/package.nix
+++ b/pkgs/by-name/sp/spicetify-cli/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "spicetify-cli";
-  version = "2.46.7";
+  version = "2.47.0";
 
   src = fetchFromGitHub {
     owner = "spicetify";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TO6YD22EvBG9QgkgVlXHxxLYpN42jcPPDlVSmrSd9RU=";
+    hash = "sha256-AouMpVZh1Y89h8FQShxJtNNDDiM1N0eEkBlgO4I5USY=";
   };
 
-  vendorHash = "sha256-F16qjdsdHbPMhdeTK1gDboLLwz729PzmNt0D6VsmFfU=";
+  vendorHash = "sha256-eUJSN3cwQKIiBIZ05F28efHAfDW+Ie6bLZNre2hpkC8=";
 
   postPatch = ''
     substituteInPlace src/preprocess/preprocess.go \
