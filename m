From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-kms-plugin: 0.17.0 -> 0.18.0
Date: Thu, 24 Dec 2026 19:08:51 +0000
Message-ID: <606999.patch.9ba36002ae49@nixpkgs.nixlore.dev>
In-Reply-To: <606999@nixpkgs.nixlore.dev>
References: <606999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606999/commits/9ba36002ae49e0dd3fe85c3eacd3defe045e5022
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-kms-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/step-kms-plugin/package.nix b/pkgs/by-name/st/step-kms-plugin/package.nix
index db0994185772..b9c6cc3f528b 100644
--- a/pkgs/by-name/st/step-kms-plugin/package.nix
+++ b/pkgs/by-name/st/step-kms-plugin/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "step-kms-plugin";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "smallstep";
     repo = "step-kms-plugin";
     rev = "v${version}";
-    hash = "sha256-c9QRyrohktS/ZjG6DOeNXaFRiqxDCdst00m0xjcg9SQ=";
+    hash = "sha256-sYLprBUcdRwam78PknbySS9NDRI+bK2JWU3HZuvOkZk=";
   };
 
-  vendorHash = "sha256-5bnYtj4Dda3PiU9NAP32tOC6hZxwIbAynNZuAmMOs+A=";
+  vendorHash = "sha256-WC4O5luv7ISySpBoLZL/XRhxXlOys4nmoxU9tbMNR24=";
 
   proxyVendor = true;
 
