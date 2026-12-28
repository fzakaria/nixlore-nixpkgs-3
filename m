From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifrextractor-rs: 1.6.1 -> 1.7.0
Date: Mon, 28 Dec 2026 23:25:52 +0000
Message-ID: <608720.patch.54156a062e61@nixpkgs.nixlore.dev>
In-Reply-To: <608720@nixpkgs.nixlore.dev>
References: <608720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608720/commits/54156a062e6130ae09822d50497f8b84bc52f3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifrextractor-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/if/ifrextractor-rs/package.nix b/pkgs/by-name/if/ifrextractor-rs/package.nix
index 7df79c23b383..2a4f67b5bd6b 100644
--- a/pkgs/by-name/if/ifrextractor-rs/package.nix
+++ b/pkgs/by-name/if/ifrextractor-rs/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ifrextractor-rs";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "LongSoft";
     repo = "ifrextractor-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Us9p/W5/fsk3gE9xUIDwbhILe/y9GGTkf1N+qKo1n5U=";
+    hash = "sha256-n8IJeiWF8eWgi95Sa9una5uXMBs6ztyKufVMy5i81uw=";
   };
 
-  cargoHash = "sha256-Co8mzfZJRUCBSEXr65vWbQUtmXZSN1AMgLID/Zo9BVc=";
+  cargoHash = "sha256-yKI45OMD5fSnzWgUyY9v2H2Yp6mOCV7HWWYFA+qX/QI=";
 
   meta = {
     description = "Rust utility to extract UEFI IFR data into human-readable text";
