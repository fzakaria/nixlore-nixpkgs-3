From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libtorrent-rasterbar-1_2_x: disable auto updates
Date: Mon, 28 Dec 2026 14:46:26 +0000
Message-ID: <608520.patch.5dec10e6d5a8@nixpkgs.nixlore.dev>
In-Reply-To: <608520@nixpkgs.nixlore.dev>
References: <608520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608520/commits/5dec10e6d5a895c414e64e65a39e0975ed1e5dea
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 90b455987811..b3320601b250 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -13,6 +13,7 @@
 }:
 
 let
+  # nixpkgs-update: no auto update
   version = "1.2.20";
 
   # Make sure we override python, so the correct version is chosen
