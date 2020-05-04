From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nodePackages: move some packages to central node-packages-v10.json
Date: Mon, 04 May 2020 13:44:07 +0000
Message-ID: <86776.patch.6ca4ccb32e52@nixpkgs.nixlore.dev>
In-Reply-To: <86776@nixpkgs.nixlore.dev>
References: <86776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86776/commits/6ca4ccb32e526ca8276a7f5126b828f2c15dc8ec
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.json            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index 9ea5b2ec15d9..a6c1773a820f 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -11,11 +11,13 @@
 , "@webassemblyjs/wast-refmt"
 , "alloy"
 , "asar"
+, "base16-builder"
 , "bash-language-server"
 , "bower"
 , "bower2nix"
 , "browserify"
 , "castnow"
+, {"@google/clasp": "2.3.0"}
 , "clean-css"
 , "coc-css"
 , "coc-emmet"
@@ -55,15 +57,26 @@
 , "cordova"
 , "cpy-cli"
 , "create-cycle-app"
+, "create-elm-app"
 , "create-react-app"
 , "create-react-native-app"
+, { "cryptpad": "git+https://github.com/xwiki-labs/cryptpad.git#3.13.0" }
 , "csslint"
 , "dat"
 , "dhcp"
 , "dnschain"
 , "dockerfile-language-server-nodejs"
 , "elasticdump"
+, "elm-analyse"
+, "elm-coverage"
+, "elm-doc-preview"
+, "elm-live"
 , "elm-oracle"
+, "@elm-tooling/elm-language-server"
+, "elm-test"
+, "elm-upgrade"
+, "elm-verify-examples"
+, "elm-xref"
 , "emoj"
 , "emojione"
 , "eslint"
