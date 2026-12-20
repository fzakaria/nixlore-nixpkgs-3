From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etcd_3_5: 3.5.36 -> 3.5.37
Date: Sun, 20 Dec 2026 12:51:03 +0000
Message-ID: <605057.patch.da98df38fd72@nixpkgs.nixlore.dev>
In-Reply-To: <605057@nixpkgs.nixlore.dev>
References: <605057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605057/commits/da98df38fd722aee3dd6e22a758ff5f56c151129
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe32573e96ba8a46338c660660b5411c324a2e54)
---
 pkgs/by-name/et/etcd_3_5/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_5/package.nix b/pkgs/by-name/et/etcd_3_5/package.nix
index 925461fa4b9a..c7888707ca5b 100644
--- a/pkgs/by-name/et/etcd_3_5/package.nix
+++ b/pkgs/by-name/et/etcd_3_5/package.nix
@@ -7,11 +7,11 @@
 }:
 
 let
-  version = "3.5.36";
-  etcdSrcHash = "sha256-N23S8s5q01UqbljYHotooEUyh/U15coB6cdl7fX+PHA=";
-  etcdServerVendorHash = "sha256-2ldY7t0mtaabGBThJTpm7kaOlLKyZEhpqgEMEbOm2jA=";
-  etcdUtlVendorHash = "sha256-UHTzwQfql9AEj24X1EuwFN6srH8wZxF5sXrFev6Y1VE=";
-  etcdCtlVendorHash = "sha256-eGvoL124b8827S8lSfwWBqDoHp7FdI8zNoGDaWOK2Es=";
+  version = "3.5.37";
+  etcdSrcHash = "sha256-/ArxcCRhnGwsA+S60vvjt1B5+Iv+schnD2BjCzzPf2I=";
+  etcdServerVendorHash = "sha256-Pzdvj6fAG+A3l1YBBMFhCD+Gw2nYAc+CR6UMCCLzjTw=";
+  etcdUtlVendorHash = "sha256-YAj4KedzBkWKTiRIib5WuYxGF3jDkOg02Izp4/xZJbA=";
+  etcdCtlVendorHash = "sha256-p4hhjldHv2GW8al7fEZzjCy9ql7e6LfM3gbK/Kk0HI8=";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
