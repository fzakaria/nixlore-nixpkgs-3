From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tests: bittorrent: add bobvanderlinden as maintainer
Date: Sat, 06 Oct 2018 04:40:34 +0000
Message-ID: <47956.patch.fc8769dbfcd8@nixpkgs.nixlore.dev>
In-Reply-To: <47956@nixpkgs.nixlore.dev>
References: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956/commits/fc8769dbfcd80babf0e60d22eba0f576ceb011b2
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fbc521bf9e5415f63ec6ae4e490cd9f0644466d)
---
 nixos/tests/bittorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index bb276a8ee06b..8977be9b859f 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -23,7 +23,7 @@ in
 {
   name = "bittorrent";
   meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ domenkozar eelco chaoflow rob wkennington ];
+    maintainers = [ domenkozar eelco chaoflow rob wkennington bobvanderlinden ];
   };
 
   nodes =
