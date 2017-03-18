From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] Move slim folder
Date: Sat, 18 Mar 2017 12:10:08 +0000
Message-ID: <24008.patch.12de6bb21121@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/12de6bb2112178924401bc98bdef8664bbf96849
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index faaa7118a2cd..212270b2af0d 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -70,6 +70,7 @@ buildPerlPackage rec {
     mv lib tmp
     mkdir -p lib/perl5/
     mv tmp lib/perl5/site_perl
+    mv Slim lib/perl5/site_perl
   ";
 
   doCheck = false;
