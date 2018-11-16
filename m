From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nodePackages.docker-registry-server: remove
Date: Fri, 16 Nov 2018 11:35:16 +0000
Message-ID: <50451.patch.26cb156942bf@nixpkgs.nixlore.dev>
In-Reply-To: <50451@nixpkgs.nixlore.dev>
References: <50451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50451/commits/26cb156942bf0acfca297726af9b78e364961d1b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project is dead and superseeded by docker-distribution that we have packaged.
---
 pkgs/development/node-packages/node-packages-v8.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
index 49410016383d..2e0f402eae9a 100644
--- a/pkgs/development/node-packages/node-packages-v8.json
+++ b/pkgs/development/node-packages/node-packages-v8.json
@@ -19,7 +19,6 @@
 , "dat"
 , "dhcp"
 , "dnschain"
-, "docker-registry-server"
 , "elasticdump"
 , "elm-oracle"
 , "elm-test"
