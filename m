From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xiaomi-weather: 0.2.0 -> 0.3.0
Date: Sun, 27 Dec 2026 05:31:47 +0000
Message-ID: <607927.patch.c9119fa7d6ab@nixpkgs.nixlore.dev>
In-Reply-To: <607927@nixpkgs.nixlore.dev>
References: <607927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607927/commits/c9119fa7d6abf42a7a065409d250e32842004c35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xiaomi-weather/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-weather/default.nix b/pkgs/development/python-modules/xiaomi-weather/default.nix
index b85cd651ea46..c212f0ae6ad1 100644
--- a/pkgs/development/python-modules/xiaomi-weather/default.nix
+++ b/pkgs/development/python-modules/xiaomi-weather/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-weather";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shirok1";
     repo = "python-xiaomi-weather";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wii69gKBfjt6h+W61QNhc6fChR1UChbyLVLtEXKsTY4=";
+    hash = "sha256-FO0jwNCmw52S9DvfapXfbIcV8b0DgIifoOi/j6F4HQI=";
   };
 
   build-system = [ hatchling ];
