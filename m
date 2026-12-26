From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spire: 1.16.1 -> 1.17.0
Date: Sat, 26 Dec 2026 20:18:58 +0000
Message-ID: <607753.patch.e9338d66c583@nixpkgs.nixlore.dev>
In-Reply-To: <607753@nixpkgs.nixlore.dev>
References: <607753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607753/commits/e9338d66c58347beeaa52a5107ad10d0040b56f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
index b3754c96e295..3cac52da14e9 100644
--- a/pkgs/by-name/sp/spire/package.nix
+++ b/pkgs/by-name/sp/spire/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "spire";
-  version = "1.16.1";
+  version = "1.17.0";
 
   outputs = [
     "out"
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "spiffe";
     repo = "spire";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-PSeKswsfOSV64MNU/DLA7Emazm5DRcg88U/8E4K5M7Y=";
+    sha256 = "sha256-oaCiyV8fo4+j+yXWNKlgHbbiwWGOY+XR3ta0uJkJh/w=";
   };
 
   # Needed for github.co/google/go-tpm-tools/simulator  which contains non-go files that `go mod vendor` strips
   proxyVendor = true;
-  vendorHash = "sha256-0zgePU3En/uKDG/RaiZEZeMML5T0nOb1+Cs/zOn30Ik=";
+  vendorHash = "sha256-T75V3lZRLnN1bSoS6JtuH0U12Vkl4sHZwfmZRTBrPqY=";
 
   buildInputs = [ openssl ];
 
