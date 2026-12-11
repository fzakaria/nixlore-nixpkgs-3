From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: 0.13.6 -> 0.14.1
Date: Fri, 11 Dec 2026 16:48:44 +0000
Message-ID: <600904.patch.127dcf65019d@nixpkgs.nixlore.dev>
In-Reply-To: <600904@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904/commits/127dcf65019dc35fe2d6ec2ac99824dda51a0f44
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index 94597b71c47a..17817cb1b0d5 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -13,16 +13,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "entire";
-  version = "0.13.6";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "entireio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YISMBcYgKR1AKDUbvSgDPlUz6yJYnSoApS16NdI9PrQ=";
+    hash = "sha256-M8Iuw9CN1zIn6he5A7ES53i0rjdXfJys7QQvWg9QidY=";
   };
 
-  vendorHash = "sha256-cN2Qr6SMR6eUlF108QKQyf7KMMRcxDJSFwATSj9iMUo=";
+  vendorHash = "sha256-3ZK6+QVRwDMqW+0a9YFsxbNDYay3zRJ7o7hXE9MjYgs=";
 
   subPackages = [
     "cmd/entire"
