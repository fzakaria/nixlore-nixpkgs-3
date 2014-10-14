From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update sha256
Date: Tue, 14 Oct 2014 21:59:35 +0000
Message-ID: <4528.patch.421eaa5f13d0@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/421eaa5f13d09fb6450f5cba541a94ffac50971c
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/google-cloud-sdk/default.nix b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
index c79d0a417f72..8862af9b87f2 100644
--- a/pkgs/tools/virtualization/google-cloud-sdk/default.nix
+++ b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   name = "google-cloud-sdk";
   src = fetchurl {
     url = "https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz";
-    sha256 = "cc649eb16195c73c2668a73931e46635dd02fc24090cf137a20806b11911c705";
+    sha256 = "0svlzks2xvy19qqnrifkdyzsazn9fypyn7y29r53260b4hfb83dy";
   };
 
   buildInputs = [ python jdk which ];
