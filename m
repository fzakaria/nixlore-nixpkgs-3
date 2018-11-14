From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nodePackages.jsontool: remove
Date: Wed, 14 Nov 2018 18:56:16 +0000
Message-ID: <50361.patch.096639f4039d@nixpkgs.nixlore.dev>
In-Reply-To: <50361@nixpkgs.nixlore.dev>
References: <50361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50361/commits/096639f4039dbf872904d456a94b8e5dd89941c3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually now json which we also have: npmjs.com/package/jsontool
cc @rbvermaa
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index fc12290fe3c5..4dfc2ee409c0 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -50,7 +50,6 @@
 , "json"
 , "js-beautify"
 , "jsonlint"
-, "jsontool"
 , "json-diff"
 , "json-refs"
 , "json-server"
