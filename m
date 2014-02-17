From: "Luca Bruno" <luca.bruno@immobiliare.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome3: Add missing yelp_tools in gnome-3/default.nix
Date: Mon, 17 Feb 2014 11:53:58 +0000
Message-ID: <1763.patch.d8dd998ff0bc@nixpkgs.nixlore.dev>
In-Reply-To: <1763@nixpkgs.nixlore.dev>
References: <1763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1763/commits/d8dd998ff0bc1d3ee6c7d897d12124c1a948190a
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index b0c0f6c7f785..bc6a2ff68425 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -90,6 +90,8 @@ rec {
 
   yelp_xsl = callPackage ./core/yelp-xsl { };
 
+  yelp_tools = callPackage ./core/yelp-tools { };
+
   zenity = callPackage ./core/zenity { };
 
 
