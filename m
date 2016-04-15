From: "Scott R. Parish" <srparish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irssi: add description
Date: Fri, 15 Apr 2016 18:26:43 +0000
Message-ID: <14738.patch.31b478d692e8@nixpkgs.nixlore.dev>
In-Reply-To: <14738@nixpkgs.nixlore.dev>
References: <14738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14738/commits/31b478d692e8bed0c13cf94521603584937b6cb6
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make it show up if people search for 'irc'
---
 pkgs/applications/networking/irc/irssi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/irc/irssi/default.nix b/pkgs/applications/networking/irc/irssi/default.nix
index d6b57b6cb0d7..a467cead17c4 100644
--- a/pkgs/applications/networking/irc/irssi/default.nix
+++ b/pkgs/applications/networking/irc/irssi/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage    = http://irssi.org;
+    description = "A terminal based IRC client";
     platforms   = stdenv.lib.platforms.unix;
     maintainers = with stdenv.lib.maintainers; [ lovek323 ];
   };
