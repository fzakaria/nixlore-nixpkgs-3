From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xk6: 1.5.1 -> 1.5.3
Date: Sun, 20 Dec 2026 22:55:35 +0000
Message-ID: <605252.patch.38fd81989421@nixpkgs.nixlore.dev>
In-Reply-To: <605252@nixpkgs.nixlore.dev>
References: <605252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605252/commits/38fd81989421c48693cf2dffbffe83d8264d3fb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xk6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index 352aa200e542..c52c1065f857 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "xk6";
-  version = "1.5.1";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "xk6";
     tag = "v${version}";
-    hash = "sha256-/SG971KrTlU/jHWl1NKlC336LakO7ZRMZBkKZkMXrP8=";
+    hash = "sha256-choxOx1/nih3zwQn7l2nH3vvK61dBl/VT5ajblyB7OQ=";
   };
 
   vendorHash = null;
