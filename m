From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nodePackages.istanbul: remove
Date: Wed, 14 Nov 2018 18:56:14 +0000
Message-ID: <50361.patch.d5497d897933@nixpkgs.nixlore.dev>
In-Reply-To: <50361@nixpkgs.nixlore.dev>
References: <50361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50361/commits/d5497d8979333a5ee32a57d66ecb18472df0a4b2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version was deprecated by upstream: https://github.com/gotwarlost/istanbul#readme

cc @svanderburg
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 95f71b81aa24..075c0ecfbf38 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -42,7 +42,6 @@
 , "http-server"
 , "ionic"
 , "ios-deploy"
-, "istanbul"
 , "imapnotify"
 , "jake"
 , "javascript-typescript-langserver"
