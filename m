From: =?utf-8?q?Steve_M=C3=BCller?= <st.mueller@dzh-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: 7.0.1 -> 7.0.2
Date: Fri, 08 Jan 2016 09:52:10 +0000
Message-ID: <12233.patch.4341df2f70b2@nixpkgs.nixlore.dev>
In-Reply-To: <12233@nixpkgs.nixlore.dev>
References: <12233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12233/commits/4341df2f70b2b83c8a24e58d97d4621b6d799de9
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 6760b88dac60..e82ef54ac655 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -303,8 +303,8 @@ in {
   };
 
   php70 = generic {
-    version = "7.0.1";
-    sha256 = "0hiyv71ysbzcl3kf28phjyycp7myjd89l8f28arrf4q0vb8kpkh4";
+    version = "7.0.2";
+    sha256 = "0di2vallv5kry85l67za25nq4f2hjr8fad5j0c06nb69v7xpa6wv";
   };
 
 }
