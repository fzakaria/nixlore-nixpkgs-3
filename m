From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] moon: 2.6.5 -> 2.6.7
Date: Thu, 26 Nov 2026 14:40:57 +0000
Message-ID: <593662.patch.7a05cbb26b9b@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/7a05cbb26b9b84ab40c3fd40621aebda35cdf58e
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144057.5UJrgX-l7SD6HfHahofInUcm3sSOTJH5cs5ktnToWsg@z>

---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index f21aaae0651d..6a8360552b1a 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.6.5";
+  version = "2.6.7";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8hFkMycHklfFZEdEzqxAt63ajQ8Wk5dusC65bpiNxbw=";
+    hash = "sha256-GVrf3+tCMBNriMBtYpA8TS7dNDvQB5PLjHO/ZqHSCUY=";
   };
 
-  cargoHash = "sha256-UqyfHdHN4i7Cuw1bN2BH8mQh3TAdl4JN9pP4q2EiNcQ=";
+  cargoHash = "sha256-lz4afjYvvR1JAQXQn3xMw3vO5foO44zGRuW7gtwcvko=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
