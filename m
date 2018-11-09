From: "Christian Rackerseder" <git@echooff.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nodePackages.cpy-cli: init at 2.0.0
Date: Fri, 09 Nov 2018 08:52:46 +0000
Message-ID: <50003.patch.525587ce81f4@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003/commits/525587ce81f4c88b389f9659fe5badb871889b95
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #50303
---
 pkgs/development/node-packages/node-packages-v10.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index 73b1cf43dbc2..9a5d2dc51940 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -12,6 +12,7 @@
 , "coinmon"
 , "configurable-http-proxy"
 , "cordova"
+, "cpy-cli"
 , "create-cycle-app"
 , "create-react-app"
 , "create-react-native-app"
