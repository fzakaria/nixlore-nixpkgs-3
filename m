From: "Periklis Tsirakidis" <periklis.tsirakidis@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-9_x: update version to 9.5.0
Date: Mon, 05 Feb 2018 17:50:22 +0000
Message-ID: <34632.patch.ea5c21d4f4e0@nixpkgs.nixlore.dev>
In-Reply-To: <34632@nixpkgs.nixlore.dev>
References: <34632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34632/commits/ea5c21d4f4e082962eff3a66cdee62f3c7c58d8d
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v9.nix b/pkgs/development/web/nodejs/v9.nix
index f93dba1aec48..79f364be2000 100644
--- a/pkgs/development/web/nodejs/v9.nix
+++ b/pkgs/development/web/nodejs/v9.nix
@@ -5,7 +5,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "9.4.0";
-    sha256 = "035j44xkji9dxddlqws6ykkbyphbkhwhz700arpgz20jz3qf20vm";
+    version = "9.5.0";
+    sha256 = "0v8lspfca820mf45dj9hb56q00syhrqw5wmqmy1vnrcb6wx4csv6";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];
   }
