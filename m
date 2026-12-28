From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] kitex: 0.16.4 -> 0.17.0
Date: Mon, 28 Dec 2026 00:55:15 +0000
Message-ID: <608285.patch.4fcbca219fde@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/4fcbca219fdeec60a267590245fb8a484c54c1c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitex/package.nix b/pkgs/by-name/ki/kitex/package.nix
index 58ca4f914647..defb6e9e772a 100644
--- a/pkgs/by-name/ki/kitex/package.nix
+++ b/pkgs/by-name/ki/kitex/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kitex";
-  version = "0.16.4";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "cloudwego";
     repo = "kitex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VfNN8k4+rjKyWASLKW4oPDOTpPjWR854s+R2ZGn4wB8=";
+    hash = "sha256-iJTeb20Q61baOjlP8UIDFysmsu6Dli+V8iXmL3mpuGM=";
   };
 
   vendorHash = "sha256-E69Fc23Yc2pJdFcKL5USoZCFeIkBUcSaGVbZ4ohjTIQ=";
