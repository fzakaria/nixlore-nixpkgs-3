From: "Evan Rutledge Borden" <evan.borden@skedge.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update flash version.
Date: Tue, 10 Feb 2015 16:51:43 +0000
Message-ID: <6287.patch.92dd442e438e@nixpkgs.nixlore.dev>
In-Reply-To: <6287@nixpkgs.nixlore.dev>
References: <6287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6287/commits/92dd442e438e34f71ba725804332c5f5d4d9473f
X-GitHub-Login: eborden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/mozilla-plugins/flashplayer-11/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
index 0bac9ab32b36..253d9fc20b77 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
@@ -36,7 +36,7 @@
 
 let
   # -> http://get.adobe.com/flashplayer/
-  version = "11.2.202.425";
+  version = "11.2.202.442";
 
   src =
     if stdenv.system == "x86_64-linux" then
