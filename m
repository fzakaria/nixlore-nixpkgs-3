From: "Fatih Altinok" <photonia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: 9.3.0 -> 9.4.0
Date: Wed, 10 Jan 2018 17:15:06 +0000
Message-ID: <33707.patch.c589f0462a8f@nixpkgs.nixlore.dev>
In-Reply-To: <33707@nixpkgs.nixlore.dev>
References: <33707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33707/commits/c589f0462a8f30c80ba674f783f8e2b9d0f4890b
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v9.nix b/pkgs/development/web/nodejs/v9.nix
index 1a2184d4cb9a..f93dba1aec48 100644
--- a/pkgs/development/web/nodejs/v9.nix
+++ b/pkgs/development/web/nodejs/v9.nix
@@ -5,7 +5,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "9.3.0";
-    sha256 = "1kap1hi4am5advfp6yb3bd5nhd2wx2j72cjq8qqg7yh95xg0g25j";
+    version = "9.4.0";
+    sha256 = "035j44xkji9dxddlqws6ykkbyphbkhwhz700arpgz20jz3qf20vm";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];
   }
