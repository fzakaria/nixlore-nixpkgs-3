From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nodePackages.phantomjs: remove
Date: Fri, 16 Nov 2018 11:35:20 +0000
Message-ID: <50451.patch.03111b63a41e@nixpkgs.nixlore.dev>
In-Reply-To: <50451@nixpkgs.nixlore.dev>
References: <50451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50451/commits/03111b63a41eb74a35383372e763a37399afcc63
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have phantomjs/phantomjs2 packaged.
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 65a88878d0df..45edc678306b 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -82,7 +82,6 @@
 , "ocaml-language-server"
 , "peerflix"
 , "peerflix-server"
-, "phantomjs"
 , "pnpm"
 , "prettier"
 , "pulp"
