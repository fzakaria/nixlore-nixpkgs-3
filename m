From: "0bobthejanitor" <0bobthejanitor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 03:18:01 +0000
Message-ID: <23547.patch.b901b1497144@nixpkgs.nixlore.dev>
In-Reply-To: <23547@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547/commits/b901b1497144a0c830cf9056fe7af9c9039ec6c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                               | 1 +
 pkgs/development/libraries/libqmlbind/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 087c2463957f..f300d3f7b1e4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -72,6 +72,7 @@
   bjornfor = "Bjørn Forsman <bjorn.forsman@gmail.com>";
   bluescreen303 = "Mathijs Kwik <mathijs@bluescreen303.nl>";
   bobakker = "Bo Bakker <bobakk3r@gmail.com>";
+  bobthejanitor = "BobTheJanitor <Chaning email>";
   bobvanderlinden = "Bob van der Linden <bobvanderlinden@gmail.com>";
   bodil = "Bodil Stokke <nix@bodil.org>";
   boothead = "Ben Ford <ben@perurbis.com>";
diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
index aec7c916b721..8e1c53a63030 100644
--- a/pkgs/development/libraries/libqmlbind/default.nix
+++ b/pkgs/development/libraries/libqmlbind/default.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/seanchas116/libqmlbind;
     description = "C bindings for QML, used for binding to other languages";
     license = with licenses; [ mit fdl13 ];
-    maintainers = [ "0BobTheJanitor <Changing Email>" ];
+    maintainers = with maintainers; [ bobthejanitor ];
   };
 }
