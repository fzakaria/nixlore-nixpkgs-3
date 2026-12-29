From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tally: 1.0.83 -> 1.0.87
Date: Tue, 29 Dec 2026 19:21:20 +0000
Message-ID: <609072.patch.dd4957f6349c@nixpkgs.nixlore.dev>
In-Reply-To: <609072@nixpkgs.nixlore.dev>
References: <609072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609072/commits/dd4957f6349cda59e8e7e415e9f2df644cbe90b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tally/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tally/package.nix b/pkgs/by-name/ca/cargo-tally/package.nix
index 6b154ecf2123..06eedc09082c 100644
--- a/pkgs/by-name/ca/cargo-tally/package.nix
+++ b/pkgs/by-name/ca/cargo-tally/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tally";
-  version = "1.0.83";
+  version = "1.0.87";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JRj+14al0hFBT9Rs3QWHeLD13ZewN+hW5L7LMHHPCLA=";
+    hash = "sha256-I/I1XTvWJbh9UwgTm32MtR12t3mgXR34DGLNSt8W3UA=";
   };
 
-  cargoHash = "sha256-oJ5PKLaq6vE9epszj6fECMrld3JdrFQhBomW6mDE3GE=";
+  cargoHash = "sha256-DdVy5XctNdY+JpggN4QHDrUi5EMgzwDIljueUV3j2sE=";
 
   meta = {
     description = "Graph the number of crates that depend on your crate over time";
