From: "Grant Wu" <grantwwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrentRasterbar_1_0 1.0.10 -> 1.0.11
Date: Thu, 10 Aug 2017 02:41:46 +0000
Message-ID: <28093.patch.a77c7e95fbb5@nixpkgs.nixlore.dev>
In-Reply-To: <28093@nixpkgs.nixlore.dev>
References: <28093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28093/commits/a77c7e95fbb56af347cc6d731f8a9c343cdcf1a9
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtorrent-rasterbar/1.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtorrent-rasterbar/1.0.nix b/pkgs/development/libraries/libtorrent-rasterbar/1.0.nix
index 97aa0145956c..877d8ed434c6 100644
--- a/pkgs/development/libraries/libtorrent-rasterbar/1.0.nix
+++ b/pkgs/development/libraries/libtorrent-rasterbar/1.0.nix
@@ -1,6 +1,6 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  version = "1.0.10";
-  sha256 = "1x5gvajplmwx869avlpx8p3c12pzi6wkgqaxmj5049nvw57l00kl";
+  version = "1.0.11";
+  sha256 = "17p34d3n29q04pvz975gfl1fyj3sg9cl5l6j673xqfq3fpyis58i";
 })
