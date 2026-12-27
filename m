From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etcd_3_6: 3.6.17 -> 3.6.18
Date: Sun, 27 Dec 2026 16:30:58 +0000
Message-ID: <608124.patch.567a13514c6c@nixpkgs.nixlore.dev>
In-Reply-To: <608124@nixpkgs.nixlore.dev>
References: <608124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608124/commits/567a13514c6c15c5ed39d87f9c42b23be886ba9d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 015691faca9290ef7a2d87abeaf1271ec562a550)
---
 pkgs/by-name/et/etcd_3_6/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_6/package.nix b/pkgs/by-name/et/etcd_3_6/package.nix
index c357ff98d13a..402cbb11e892 100644
--- a/pkgs/by-name/et/etcd_3_6/package.nix
+++ b/pkgs/by-name/et/etcd_3_6/package.nix
@@ -10,11 +10,11 @@
 }:
 
 let
-  version = "3.6.17";
-  etcdSrcHash = "sha256-xPNgHQ5++zsfNg1+m1GUMq8E7izLecBhlNqxwoSTqP4=";
-  etcdCtlVendorHash = "sha256-8nDEqoSWDqOQYBhpCRgHlZdHAPktNqT7AViKi1EbO5Q=";
-  etcdUtlVendorHash = "sha256-qgUSJ2nO7dZ8wo0Pp/faUxsQZ7tEkLKB0dYop2p4uUA=";
-  etcdServerVendorHash = "sha256-1GugyQiussvJ+2bPeg2B23hlBQU9gskTFv2Eiqw7hw8=";
+  version = "3.6.18";
+  etcdSrcHash = "sha256-mbhVPc59LxJzLvhRdzhYTyGopOKdZnZ9C32t/KKgyoA=";
+  etcdCtlVendorHash = "sha256-ddrFuPqyOYEkWzR22tiGy26/OqPqjKwLp7PJomik1xQ=";
+  etcdUtlVendorHash = "sha256-lnFPXhCpzs9OKQ+e/BAZGB+tbHJ/iWSey1RNhmiSp+I=";
+  etcdServerVendorHash = "sha256-LVrS1Y8xcPVueG4iOb4r2noWSU9K8VvZqAXScPuUlnE=";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
