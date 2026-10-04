From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flintlock: 0.15.2 -> 0.18.0
Date: Sun, 04 Oct 2026 06:11:39 +0000
Message-ID: <570075.patch.0753a4acf2e7@nixpkgs.nixlore.dev>
In-Reply-To: <570075@nixpkgs.nixlore.dev>
References: <570075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570075/commits/0753a4acf2e72aeb9a6f936473af3b14e85a5d81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flintlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flintlock/package.nix b/pkgs/by-name/fl/flintlock/package.nix
index 35f31e98c886..1c3fe5524e9c 100644
--- a/pkgs/by-name/fl/flintlock/package.nix
+++ b/pkgs/by-name/fl/flintlock/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "flintlock";
-  version = "0.15.2";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "liquidmetal-dev";
     repo = "flintlock";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tHq5yikhDsOYw6IOugmRPVs581+inwDrvLPuOOwig3k=";
+    sha256 = "sha256-OeXSliNlvvDA4xcu5p4hMk0Q1LmqaZ8k4UUx0CDpVV8=";
   };
 
-  vendorHash = "sha256-cITGlNpWoR78R6DcFsh1mieGeNLhd9L6Ap4XB0orNUk=";
+  vendorHash = "sha256-NS1L18yjyPeuSvykcwkuAn1r+1ldzAkkbBpxGKyYtiU=";
 
   subPackages = [
     "cmd/flintlock-metrics"
