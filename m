From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nodePackages.parsoid: remove
Date: Fri, 16 Nov 2018 11:35:19 +0000
Message-ID: <50451.patch.2b8cde0ce25b@nixpkgs.nixlore.dev>
In-Reply-To: <50451@nixpkgs.nixlore.dev>
References: <50451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50451/commits/2b8cde0ce25b4f35fce23c9ad388b3726d285d0b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fork seems unmaintained: https://github.com/abbradar/parsoid
cc @abradar
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 4c8e630f597e..65a88878d0df 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -80,7 +80,6 @@
 , { "npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0" }
 , "npm-check-updates"
 , "ocaml-language-server"
-, { "parsoid": "git://github.com/abbradar/parsoid#stable" }
 , "peerflix"
 , "peerflix-server"
 , "phantomjs"
