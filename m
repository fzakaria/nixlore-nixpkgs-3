From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] firefox: 47.0 -> 47.0.1
Date: Tue, 30 Aug 2016 03:02:50 +0000
Message-ID: <18105.patch.3e67bd11d8c6@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/3e67bd11d8c66aa0bd8da1f51f5d1e086d7dc458
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 653be3c802a93c7f7be747ee5e4e1f9d13ed8273)
---
 pkgs/applications/networking/browsers/firefox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index c2b9c295f0fe..d6dc5d57c0d2 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -133,9 +133,9 @@ in {
 
   firefox-unwrapped = common {
     pname = "firefox";
-    version = "47.0";
-    sha256 = "04hx6d3zjw0xw2mcihxx5sfwk882i9jhfz9pvmzlxy65hv7nz4si";
-};
+    version = "47.0.1";
+    sha256 = "0k03rkh7sirri1rc2nivgvzcb3nbyvgbldv2wgr0xs6xh4s6rhss";
+  };
 
   firefox-esr-unwrapped = common {
     pname = "firefox-esr";
