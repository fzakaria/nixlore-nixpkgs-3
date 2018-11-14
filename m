From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nodePackages.fetch-bower: remove
Date: Wed, 14 Nov 2018 18:56:12 +0000
Message-ID: <50361.patch.62f4be2a891e@nixpkgs.nixlore.dev>
In-Reply-To: <50361@nixpkgs.nixlore.dev>
References: <50361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50361/commits/62f4be2a891e957d0f8fac4bcb59b179d7fea939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was replaced by bower2nix.

cc @shlevy
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 3a259b20222d..e05e736ee923 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -28,7 +28,6 @@
 , "eslint_d"
 , "emojione"
 , { "fast-cli": "1.x" }
-, "fetch-bower"
 , "forever"
 , "git-run"
 , "git-ssb"
