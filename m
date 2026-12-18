From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flannel: 0.28.11 -> 0.29.0
Date: Fri, 18 Dec 2026 16:50:47 +0000
Message-ID: <604304.patch.c300fc7c24ca@nixpkgs.nixlore.dev>
In-Reply-To: <604304@nixpkgs.nixlore.dev>
References: <604304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604304/commits/c300fc7c24cac149b2ae6d2c4666bff9ebc3d255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flannel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flannel/package.nix b/pkgs/by-name/fl/flannel/package.nix
index c34754438fc7..6851f3d8a1a6 100644
--- a/pkgs/by-name/fl/flannel/package.nix
+++ b/pkgs/by-name/fl/flannel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "flannel";
-  version = "0.28.11";
+  version = "0.29.0";
   rev = "v${version}";
 
-  vendorHash = "sha256-Ub1U73XxeONadVJwKJ0lDWY1EJfArVpOfCPKxT8Gpsc=";
+  vendorHash = "sha256-s4Rd7mUsJ2yvV597lSA9BfUii0UrPnXSI4aLPoB5xD8=";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "flannel-io";
     repo = "flannel";
-    sha256 = "sha256-FCz16X/pBt7yQjPGVOcOtjvUNiM+7fMlHPhl5/34jPE=";
+    sha256 = "sha256-hKwJHsYTpxIsYgzX2IVOy2vjQ11fi5iiOAAI4Zri6jA=";
   };
 
   ldflags = [ "-X github.com/flannel-io/flannel/pkg/version.Version=${rev}" ];
