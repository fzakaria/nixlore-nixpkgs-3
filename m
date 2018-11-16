From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nodePackages.node-uptime: remove
Date: Fri, 16 Nov 2018 11:35:18 +0000
Message-ID: <50451.patch.69bae93175e8@nixpkgs.nixlore.dev>
In-Reply-To: <50451@nixpkgs.nixlore.dev>
References: <50451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50451/commits/69bae93175e89e3de622a2b4568877f5b314a60a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project seems unmaintained: https://github.com/fzaninotto/uptime
cc @shlevy
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index fb2e84c89710..4c8e630f597e 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -76,7 +76,6 @@
 , "node-pre-gyp"
 , "nodemon"
 , "node-red"
-, { "node-uptime": "https://github.com/fzaninotto/uptime/tarball/1c65756575f90f563a752e2a22892ba2981c79b7" }
 , "npm"
 , { "npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0" }
 , "npm-check-updates"
