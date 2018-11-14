From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nodePackages.typings: remove
Date: Wed, 14 Nov 2018 18:56:20 +0000
Message-ID: <50361.patch.16a601b30f14@nixpkgs.nixlore.dev>
In-Reply-To: <50361@nixpkgs.nixlore.dev>
References: <50361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50361/commits/16a601b30f14ab60b1ca60a6f5e50042acd0703e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was deprecated by types, see npmjs.com/package/typings
cc @ therealpxc
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index b15674d4c362..7c6630f4b623 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -115,7 +115,6 @@
 , "triton"
 , "ttf2eot"
 , "typescript"
-, "typings"
 , "uglify-js"
 , "ungit"
 , "vue-cli"
