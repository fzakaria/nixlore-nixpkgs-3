From: =?utf-8?q?Steve_M=C3=BCller?= <st.mueller@dzh-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: 5.5.30 -> 5.5.31
Date: Fri, 08 Jan 2016 09:49:46 +0000
Message-ID: <12232.patch.52503264743b@nixpkgs.nixlore.dev>
In-Reply-To: <12232@nixpkgs.nixlore.dev>
References: <12232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12232/commits/52503264743b15210d458290b117ebb5c0979eec
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 6760b88dac60..d498a922b4cd 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -293,8 +293,8 @@ in {
   };
 
   php55 = generic {
-    version = "5.5.30";
-    sha256 = "0a9v7jq8mr15dcim23rzcfgpijc5k1rkc4qv9as1rpgc7iqjlcz7";
+    version = "5.5.31";
+    sha256 = "0xx23gb70jsgbd772hy8f79wh2rja617s17gnx4vgklxk8mkhjpv";
   };
 
   php56 = generic {
