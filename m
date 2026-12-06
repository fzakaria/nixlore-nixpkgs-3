From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infrastructure-agent: 2.1.3 -> 2.3.1
Date: Sun, 06 Dec 2026 19:44:24 +0000
Message-ID: <598428.patch.ab12b728cd64@nixpkgs.nixlore.dev>
In-Reply-To: <598428@nixpkgs.nixlore.dev>
References: <598428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598428/commits/ab12b728cd64cfad45a20a4250140708214f1572
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infrastructure-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infrastructure-agent/package.nix b/pkgs/by-name/in/infrastructure-agent/package.nix
index 0b0870f3508e..6cac679e6a04 100644
--- a/pkgs/by-name/in/infrastructure-agent/package.nix
+++ b/pkgs/by-name/in/infrastructure-agent/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "infrastructure-agent";
-  version = "2.1.3";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "newrelic";
     repo = "infrastructure-agent";
     rev = finalAttrs.version;
-    hash = "sha256-vtGpyWlBoWMQ0mHukzNMMjhQ0iEjaKu1w+dtxayPNJs=";
+    hash = "sha256-tLQq7oNZDrcxy7QJy+jM3ytEJIcyKAfDknJSAcCQ2d0=";
   };
 
-  vendorHash = "sha256-DeQiYKqsFG2IodmgZEKmJsCsxJzdKH1cDHz1nwX3sKo=";
+  vendorHash = "sha256-rW/xbDmUA+38E43UCgM/yPzx5S2JLsJiqB5Zn8izS1o=";
 
   ldflags = [
     "-s"
