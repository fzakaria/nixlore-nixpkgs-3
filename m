From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: 4.10.6 -> 4.10.7
Date: Sat, 02 Jan 2027 15:21:01 +0000
Message-ID: <610655.patch.ca9f2dd67b88@nixpkgs.nixlore.dev>
In-Reply-To: <610655@nixpkgs.nixlore.dev>
References: <610655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610655/commits/ca9f2dd67b88d1ce33fd3df77f69f7f2d273cac8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.10.7
(cherry picked from commit c62f7307fcf2ffddf552d4ca57dfa0a80aecc52d)
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 5dd894a41e36..11b8a891a136 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -106,11 +106,11 @@ assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 
 stdenv.mkDerivation rec {
   pname = "weechat";
-  version = "4.10.6";
+  version = "4.10.7";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-kUJjeS5mklLgwL4PTWcaGCk078K+SrcVduWtdTy8Sgk=";
+    hash = "sha256-d3RizUb+DPIu6a9gqUOhnsmFWy83wk5dbaZ3aSJRA7Y=";
   };
 
   patches = [
