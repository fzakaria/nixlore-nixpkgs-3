From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: init vue, html & css languageservers
Date: Mon, 08 Apr 2019 18:28:27 +0000
Message-ID: <59184.patch.ccede2a7ee85@nixpkgs.nixlore.dev>
In-Reply-To: <59184@nixpkgs.nixlore.dev>
References: <59184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59184/commits/ccede2a7ee85a3ec87da4a9cdd62435402968a15
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages-v10.json | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index eba1d9a48531..383ab5b860a4 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -135,8 +135,11 @@
 , "typescript-language-server"
 , "uglify-js"
 , "ungit"
+, "vscode-css-languageserver-bin"
+, "vscode-html-languageserver-bin"
 , "vue-cli"
 , "@vue/cli"
+, "vue-language-server"
 , "@webassemblyjs/cli"
 , "@webassemblyjs/repl"
 , "@webassemblyjs/wasm-strip"
