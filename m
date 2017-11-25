From: "rbasso" <rbasso@sharpgeeks.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exercism: 2.4.0 -> 2.4.1
Date: Sat, 25 Nov 2017 21:44:32 +0000
Message-ID: <32046.patch.0b21d1b684fa@nixpkgs.nixlore.dev>
In-Reply-To: <32046@nixpkgs.nixlore.dev>
References: <32046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32046/commits/0b21d1b684fa50ad85e6c2c2924492be65c4a81d
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/exercism/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/exercism/default.nix b/pkgs/applications/misc/exercism/default.nix
index d0b98863d203..74aab5e7e130 100644
--- a/pkgs/applications/misc/exercism/default.nix
+++ b/pkgs/applications/misc/exercism/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name    = "exercism-${version}";
-  version = "2.4.0";
+  version = "2.4.1";
 
   goPackagePath = "github.com/exercism/cli";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner  = "exercism";
     repo   = "cli";
     rev    = "v${version}";
-    sha256 = "1hl13sr4ymqg9sjhkxdmhf8cfw69cic3bysw34xfv2j6bjjxfwaa";
+    sha256 = "1nab4459zi2gkh18k9vsm54bz39c2sb60v2xy0i72j1vd99axjjj";
   };
 
   meta = with stdenv.lib; {
