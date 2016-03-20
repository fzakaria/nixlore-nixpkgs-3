From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quassel: 0.12.2 -> 0.12.3
Date: Sun, 20 Mar 2016 15:42:54 +0000
Message-ID: <14080.patch.f48cde5b74b4@nixpkgs.nixlore.dev>
In-Reply-To: <14080@nixpkgs.nixlore.dev>
References: <14080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14080/commits/f48cde5b74b41ada8785738312117f402e429d2e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/quassel/default.nix | 2 +-
 pkgs/applications/networking/irc/quassel/qt-5.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
index aca68f94670d..0c89b002f47c 100644
--- a/pkgs/applications/networking/irc/quassel/default.nix
+++ b/pkgs/applications/networking/irc/quassel/default.nix
@@ -25,7 +25,7 @@ let
 
 in with stdenv; mkDerivation rec {
 
-  version = "0.12.2";
+  version = "0.12.3";
   name = "quassel${tag}-${version}";
 
   src = fetchurl {
diff --git a/pkgs/applications/networking/irc/quassel/qt-5.nix b/pkgs/applications/networking/irc/quassel/qt-5.nix
index 19e0c475c665..f401cace06ec 100644
--- a/pkgs/applications/networking/irc/quassel/qt-5.nix
+++ b/pkgs/applications/networking/irc/quassel/qt-5.nix
@@ -36,7 +36,7 @@ let
 
 in with stdenv; mkDerivation rec {
 
-  version = "0.12.2";
+  version = "0.12.3";
   name = "quassel${tag}-${version}";
 
   src = fetchurl {
