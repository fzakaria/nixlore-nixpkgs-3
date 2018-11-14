From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nodePackages.stylus: remove
Date: Wed, 14 Nov 2018 18:56:21 +0000
Message-ID: <50361.patch.e15babe35edb@nixpkgs.nixlore.dev>
In-Reply-To: <50361@nixpkgs.nixlore.dev>
References: <50361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50361/commits/e15babe35edb7fb517564271987f93aa313270bf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project has had no release in three, development seems stall: npmjs.com/package/stylus

cc @svanderburg
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 7c6630f4b623..23dfdb903060 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -105,7 +105,6 @@
 , "statsd"
 , "statsd-influxdb-backend"
 , "statsd-librato-backend"
-, "stylus"
 , "svgo"
 , "swagger"
 , "tern"
