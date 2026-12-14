From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goperf: 0-unstable-2026-11-17 -> 0-unstable-2026-12-09
Date: Mon, 14 Dec 2026 22:43:54 +0000
Message-ID: <602531.patch.1c8e10f5c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <602531@nixpkgs.nixlore.dev>
References: <602531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602531/commits/1c8e10f5c3bc68d550f25d60a3f4c171da0aa5bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index 4b5cc83bb4c2..8b80917e82f5 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "goperf";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-12-09";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "4febdb082b2ce2a0f9f6f496698aa5a2273279b8";
-    hash = "sha256-nHcqLEsIkT6GaF42hKsgGcoqCFgHY8bmPf5kdccjVE8=";
+    rev = "331cfee220ce54d788076ce2dacde2fcfb53519a";
+    hash = "sha256-J3q3c7/4euHzsuOUcVCDtRl7HaE8CkRxLyx5APCCFZ4=";
   };
 
-  vendorHash = "sha256-wJDyOBQ6aoOSv81QjCj+sUSeFkyvTnbNQLmG4H3eyDs=";
+  vendorHash = "sha256-3sBprIwhIq9hnEWfqcSgPeOAhvH3yV5NG3pE83LW2c8=";
 
   # httptest: failed to listen on a port
   __darwinAllowLocalNetworking = true;
