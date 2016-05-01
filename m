From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] openra: my maintainership
Date: Sun, 01 May 2016 01:53:53 +0000
Message-ID: <15129.patch.42cce6ab1104@nixpkgs.nixlore.dev>
In-Reply-To: <15129@nixpkgs.nixlore.dev>
References: <15129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15129/commits/42cce6ab1104612eecf6c93f702f6f6fc088927b
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix           | 1 +
 pkgs/games/openra/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 63b79ccab0b5..b71e0becae16 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -291,6 +291,7 @@
   pxc = "Patrick Callahan <patrick.callahan@latitudeengineering.com>";
   qknight = "Joachim Schiele <js@lastlog.de>";
   ragge = "Ragnar Dahlen <r.dahlen@gmail.com>";
+  rardiol = "Ricardo Ardissone <ricardo.ardissone@gmail.com>";
   rasendubi = "Alexey Shmalko <rasen.dubi@gmail.com>";
   raskin = "Michael Raskin <7c6f434c@mail.ru>";
   redbaron = "Maxim Ivanov <ivanov.maxim@gmail.com>";
diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index 071b200a72ea..de4858e70c70 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -11,6 +11,7 @@ in stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Real Time Strategy game engine recreates the C&C titles";
     homepage    = "http://www.open-ra.org/";
+    maintainers = [ maintainers.rardiol ];
     license     = licenses.gpl3;
     platforms   = platforms.linux;
   };
