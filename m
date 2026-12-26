From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/81] stalwart-vandelay: 2.0.2 -> 2.0.3
Date: Sat, 26 Dec 2026 17:02:29 +0000
Message-ID: <607698.patch.c76fcdb23312@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/c76fcdb233121d0076f6dc7176f157c97509f887
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index f20c5d4258a5..fbeef88c5413 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -12,15 +12,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "2.0.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tf9Nop0BGAMBc3UVYEtMa8oAZ/UhL5JCm5G0h1mumCE=";
+    hash = "sha256-xF5YXTn2ACJOWt4lA32ccFId76R+ZvhGqIYlfa/rAGs=";
   };
-  cargoHash = "sha256-5f0F2RHhnzIYfJVdFh8i7qVA/42Cqn2jHOS3nRESxT8=";
+  cargoHash = "sha256-OtwVbo7t5iBs6ofeB2b+gEQ2L3YBG3MYLs8cIJyCgFA=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
