From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny-collector: 0.10.0 -> 0.11.0
Date: Sat, 26 Dec 2026 14:33:09 +0000
Message-ID: <607657.patch.1768692b8130@nixpkgs.nixlore.dev>
In-Reply-To: <607657@nixpkgs.nixlore.dev>
References: <607657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607657/commits/1768692b8130b9bd0431dd36dbcf6f94a12c8a55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny-collector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
index 98ca4aee878c..711a00d5f0c5 100644
--- a/pkgs/by-name/sc/scrutiny-collector/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -9,14 +9,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "0.10.0";
+  version = "0.11.0";
   pname = "scrutiny-collector";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cJpn2FPbv/sEuleU9GUZiYl3mi6r6TuVJb117PJv1lo=";
+    hash = "sha256-59Yo4b7NgpOMqpSh9VN+YZRGKDknPd+m5mk8KCBjco4=";
   };
 
   subPackages = "collector/cmd/collector-metrics";
