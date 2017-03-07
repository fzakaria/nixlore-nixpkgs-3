From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dogecoin: cosmetic change
Date: Tue, 07 Mar 2017 02:54:21 +0000
Message-ID: <23582.patch.06969cc023cd@nixpkgs.nixlore.dev>
In-Reply-To: <23582@nixpkgs.nixlore.dev>
References: <23582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23582/commits/06969cc023cdf8b378e46741df228e32c4c190d4
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dogecoin: Fixed hash
---
 pkgs/applications/altcoins/dogecoin.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/altcoins/dogecoin.nix b/pkgs/applications/altcoins/dogecoin.nix
index 37fc1bde3142..d8df6dd8349a 100644
--- a/pkgs/applications/altcoins/dogecoin.nix
+++ b/pkgs/applications/altcoins/dogecoin.nix
@@ -6,7 +6,6 @@
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-
   name = "dogecoin" + (toString (optional (!withGui) "d")) + "-" + version;
   version = "1.10.0";
 
