From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] qt6.qtvirtualkeyboard: add optional dependency
Date: Sun, 09 Aug 2026 12:12:21 +0000
Message-ID: <550761.patch.695f30090260@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/695f3009026066c17ffd0b8de01b3f5313350319
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121221.zkhf7BQWwDwaehLyItCafn6ueNEXIcgXHnTjCjQ1_z8@z>

---
 pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index ca2b08531c86..2a963d4f0f9c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -2,6 +2,7 @@
   qtModule,
   qtbase,
   qtdeclarative,
+  qtmultimedia,
   qtsvg,
   hunspell,
 }:
@@ -11,6 +12,7 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
+    qtmultimedia
     qtsvg
     hunspell
   ];
