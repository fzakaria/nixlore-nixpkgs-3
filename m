From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd: 2.10.1 -> 2.10.2
Date: Sun, 20 Dec 2026 08:44:18 +0000
Message-ID: <604984.patch.d176ff377b7e@nixpkgs.nixlore.dev>
In-Reply-To: <604984@nixpkgs.nixlore.dev>
References: <604984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604984/commits/d176ff377b7e52778c8f72db98529fcb48a1850f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 5feeb5b01915..ecaa84928223 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -10,10 +10,10 @@
 }:
 
 let
-  version = "2.10.1";
-  srcHash = "sha256-pVuAZHQZM4vd8Hok8JnSJjCHnHOs03Tn3YLrEWohnLg=";
-  vendorHash = "sha256-QyxjzVJi7lvRiorh5LANXhhkBU24uElqY8xOBBrdJco=";
-  manifestsHash = "sha256-E8QSOo+IGUb1mV3p/VBBZ7JBXHKrBSzh5BZBjSzKLzc=";
+  version = "2.10.2";
+  srcHash = "sha256-yz+xrJcAlmh7AmIcykGFMnRt1Aunj5+7pZLuAqMirPE=";
+  vendorHash = "sha256-fmh1iUdDWU+HrmEjfvM9ElFiW8x+5UIdikqytK1ZTEo=";
+  manifestsHash = "sha256-rs4c04kZcAVdDmjbHxFO1d39iwHLfQv+Epr69HRfkd8=";
 
   manifests = fetchzip {
     url = "https://github.com/fluxcd/flux2/releases/download/v${version}/manifests.tar.gz";
