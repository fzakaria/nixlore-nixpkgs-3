From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etcd_3_5: 3.5.35 -> 3.5.36
Date: Sun, 20 Dec 2026 12:51:30 +0000
Message-ID: <605058.patch.453b23314944@nixpkgs.nixlore.dev>
In-Reply-To: <605058@nixpkgs.nixlore.dev>
References: <605058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605058/commits/453b233149444e1166246a11e8f10c353f12fdb8
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 911f68f035dd1a8950751bdbdd0f0cfa28624c60)
---
 pkgs/by-name/et/etcd_3_5/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_5/package.nix b/pkgs/by-name/et/etcd_3_5/package.nix
index ca94b0f80a48..c48ca69bb47b 100644
--- a/pkgs/by-name/et/etcd_3_5/package.nix
+++ b/pkgs/by-name/et/etcd_3_5/package.nix
@@ -8,11 +8,11 @@
 }:
 
 let
-  version = "3.5.35";
-  etcdSrcHash = "sha256-WdRm0djQFxrv83BwtoT53PSniLUqT58HzqJLoPEy5ko=";
-  etcdServerVendorHash = "sha256-+yQ9ylwh15mGHnPomMOUwFAfPO9EKrFBrCp6f95d3u0=";
-  etcdUtlVendorHash = "sha256-6PN9PrmMEN1xltZEVJcajkRCweKPoxMRUodCgwiN5hU=";
-  etcdCtlVendorHash = "sha256-DNvFzc0YRQyu4yZVEQRQq6rINGWlRwhp880K289+0bY=";
+  version = "3.5.36";
+  etcdSrcHash = "sha256-N23S8s5q01UqbljYHotooEUyh/U15coB6cdl7fX+PHA=";
+  etcdServerVendorHash = "sha256-2ldY7t0mtaabGBThJTpm7kaOlLKyZEhpqgEMEbOm2jA=";
+  etcdUtlVendorHash = "sha256-UHTzwQfql9AEj24X1EuwFN6srH8wZxF5sXrFev6Y1VE=";
+  etcdCtlVendorHash = "sha256-eGvoL124b8827S8lSfwWBqDoHp7FdI8zNoGDaWOK2Es=";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
