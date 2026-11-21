From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] monocle: 1.6.3 -> 1.6.4
Date: Sat, 21 Nov 2026 12:31:34 +0000
Message-ID: <591265.patch.8ad24cb0a3ed@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/8ad24cb0a3ed6cdfa3c1812b2d732c2ef404a28c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monocle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 560260a58f93..043637b84338 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wdm2nHT0fP3av0U3g4wEUccN/1AyCJavE56AZZcBa2I=";
+    hash = "sha256-zmrBAVTDmPIlS5Acn1LmMq5rZVOVJyM7WAU0itAFaB4=";
   };
 
-  cargoHash = "sha256-6Va3wsWQ2QDxvWxb/XDNwQ+DscM2KWMsh8RL+Xluco0=";
+  cargoHash = "sha256-IxRQ8QmTDIeWw4QuDav1InUyCGBWTQu4X9A6XgM32Jc=";
 
   env = {
     AWS_LC_SYS_USE_SYSTEM = true;
