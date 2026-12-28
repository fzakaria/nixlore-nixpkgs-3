From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cameradar: 6.2.1 -> 6.2.2
Date: Mon, 28 Dec 2026 10:15:48 +0000
Message-ID: <608404.patch.23ae61c977b1@nixpkgs.nixlore.dev>
In-Reply-To: <608404@nixpkgs.nixlore.dev>
References: <608404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608404/commits/23ae61c977b18c36308a22d6a26732a7aa372b5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cameradar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cameradar/package.nix b/pkgs/by-name/ca/cameradar/package.nix
index 2e0b18baef36..8c93b791b246 100644
--- a/pkgs/by-name/ca/cameradar/package.nix
+++ b/pkgs/by-name/ca/cameradar/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cameradar";
-  version = "6.2.1";
+  version = "6.2.2";
 
   src = fetchFromGitHub {
     owner = "Ullaakut";
     repo = "cameradar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t6xB5llBouAJqhrRDXlvyeplsq3wUKnOBbNj/TSbP0I=";
+    hash = "sha256-8nd8Q9eiY0o6/UKqXq0eDC/7L3fA4f0n+mJ26Mpldg0=";
   };
 
-  vendorHash = "sha256-f5N0Vu0cy9Eoxhp487unP8sVwuFRGEi5GFTQmkdoDxI=";
+  vendorHash = "sha256-csqjg1N8Yedj7oHlTlxAMUd1LCIUDeaShV2Cl+vAgKo=";
 
   nativeBuildInputs = [ pkg-config ];
 
