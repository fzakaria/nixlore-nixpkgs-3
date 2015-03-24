From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libev: set license and description
Date: Tue, 24 Mar 2015 23:11:46 +0000
Message-ID: <6970.patch.2284a1ab8ea2@nixpkgs.nixlore.dev>
In-Reply-To: <6970@nixpkgs.nixlore.dev>
References: <6970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6970/commits/2284a1ab8ea2bb6b1eddf4189e1da955dfc81b63
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream's description
---
 pkgs/development/libraries/libev/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index e96c69f21384..57e6f98fe72e 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -8,10 +8,9 @@ stdenv.mkDerivation rec {
     sha256 = "1svgc1hq4i5zsw4i02sf7xb4pk2d8kpvc1gdrd856vsmffh47pdj";
   };
   meta = {
-    description = "An event loop library remotely similar to libevent";
-    maintainers = [
-      stdenv.lib.maintainers.raskin
-    ];
+    description = "A high-performance event loop/event model with lots of features";
+    maintainers = [ stdenv.lib.maintainers.raskin ];
     platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.bsd2; # or GPL2+
   };
 }
