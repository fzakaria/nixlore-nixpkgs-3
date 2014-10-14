From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update sha
Date: Tue, 14 Oct 2014 21:59:36 +0000
Message-ID: <4528.patch.d9958c81ac32@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/d9958c81ac325e5d4e6c7313cad9d33dae53faef
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-cloud-sdk/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/google-cloud-sdk/default.nix b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
index 8862af9b87f2..5e0836e2ee9a 100644
--- a/pkgs/tools/virtualization/google-cloud-sdk/default.nix
+++ b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   name = "google-cloud-sdk";
   src = fetchurl {
     url = "https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz";
-    sha256 = "0svlzks2xvy19qqnrifkdyzsazn9fypyn7y29r53260b4hfb83dy";
+    sha256 = "1f4237a2e52b813fefd905e5a748276186e03de0f28b94532d749fcf68a2ae10";
   };
 
   buildInputs = [ python jdk which ];
@@ -31,4 +31,3 @@ stdenv.mkDerivation {
     license = stdenv.lib.licenses.asl20;
   };
 }
-
