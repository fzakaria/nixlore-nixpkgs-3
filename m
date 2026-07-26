From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightwalletd: 0.4.19 -> 0.7.0
Date: Sun, 26 Jul 2026 20:07:47 +0000
Message-ID: <546050.patch.ac2931c0dffe@nixpkgs.nixlore.dev>
In-Reply-To: <546050@nixpkgs.nixlore.dev>
References: <546050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546050/commits/ac2931c0dffeb75f3e267591c663beb221759d84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightwalletd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightwalletd/package.nix b/pkgs/by-name/li/lightwalletd/package.nix
index ef642d238272..11c6f485c63f 100644
--- a/pkgs/by-name/li/lightwalletd/package.nix
+++ b/pkgs/by-name/li/lightwalletd/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "lightwalletd";
-  version = "0.4.19";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "zcash";
     repo = "lightwalletd";
     rev = "v${version}";
-    hash = "sha256-93zR2rVRrV09rflfJbT3JMYmqyx0Lp0Acbs2ohhUL8Y=";
+    hash = "sha256-R4yP2ZlzWFtnLWmq1llnEUI+gQQoWkEwQstuzCrBnIg=";
   };
 
-  vendorHash = "sha256-bV1nJ1HUpYdziV42/ug3X+/jAdw3Wq7MdcnX327MD/w=";
+  vendorHash = "sha256-Z55VWAQJA6WJOc5+GBfJx2cv0UdelEuCkQUmMk17/VE=";
 
   ldflags = [
     "-s"
