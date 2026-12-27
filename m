From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etcd_3_6: 3.6.16 -> 3.6.17
Date: Sun, 27 Dec 2026 16:32:15 +0000
Message-ID: <608125.patch.8c15b3cf1719@nixpkgs.nixlore.dev>
In-Reply-To: <608125@nixpkgs.nixlore.dev>
References: <608125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608125/commits/8c15b3cf171925c032b03787c2fad46ccdcf3cc1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdfcc39b2a216ac64432d2af3925c861157e1458)
---
 pkgs/by-name/et/etcd_3_6/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_6/package.nix b/pkgs/by-name/et/etcd_3_6/package.nix
index 2518b0152f2f..0602164f7174 100644
--- a/pkgs/by-name/et/etcd_3_6/package.nix
+++ b/pkgs/by-name/et/etcd_3_6/package.nix
@@ -10,11 +10,11 @@
 }:
 
 let
-  version = "3.6.16";
-  etcdSrcHash = "sha256-lqVsJOGYqqb+wlogNV2T7c/RHA7G90ubM1TR2mVRlx4=";
-  etcdCtlVendorHash = "sha256-ZRXJmyPVgEMa3xSZsJhRR7Hoz26bR9zO3bQeoGE4e4o=";
-  etcdUtlVendorHash = "sha256-JhzFZ60y8cxydrx0Y9EnTDDBjlgq49Y+WL2WhAvJqvU=";
-  etcdServerVendorHash = "sha256-2a+c3MusUy9kdFNcj3LXWwK9yVwumjeAabLeRDAqsBc=";
+  version = "3.6.17";
+  etcdSrcHash = "sha256-xPNgHQ5++zsfNg1+m1GUMq8E7izLecBhlNqxwoSTqP4=";
+  etcdCtlVendorHash = "sha256-8nDEqoSWDqOQYBhpCRgHlZdHAPktNqT7AViKi1EbO5Q=";
+  etcdUtlVendorHash = "sha256-qgUSJ2nO7dZ8wo0Pp/faUxsQZ7tEkLKB0dYop2p4uUA=";
+  etcdServerVendorHash = "sha256-1GugyQiussvJ+2bPeg2B23hlBQU9gskTFv2Eiqw7hw8=";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
