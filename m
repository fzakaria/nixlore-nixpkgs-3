From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: 3.1.4 -> 3.1.6
Date: Sat, 26 Dec 2026 06:22:13 +0000
Message-ID: <607534.patch.277013c26610@nixpkgs.nixlore.dev>
In-Reply-To: <607534@nixpkgs.nixlore.dev>
References: <607534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607534/commits/277013c26610da548496af084fbb56fad8ef3389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 2f35a47dd764..b8acad98f5a0 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "azurehound";
-  version = "3.1.4";
+  version = "3.1.6";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "AzureHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZHLZ9Ntno11FDPL/fjP4Hv0vSZTrXSLRJRZHXMmlH4=";
+    hash = "sha256-vl/NtF8kp1XSLLKogy9Q8AmPEAB21y0Xc9FrL7n4ueA=";
   };
 
-  vendorHash = "sha256-buRaFYHQwaqVRig+94rLJ0rCSDV2ohb9HNUPxyIIq1g=";
+  vendorHash = "sha256-aHnAypZztuVsNeph/22ozPNWuvgajjgNZtGBX3FlhFs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
