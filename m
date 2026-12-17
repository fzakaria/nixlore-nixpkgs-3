From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 5.0.10 -> 5.0.11
Date: Thu, 17 Dec 2026 20:34:08 +0000
Message-ID: <603916.patch.48cc374a13e5@nixpkgs.nixlore.dev>
In-Reply-To: <603916@nixpkgs.nixlore.dev>
References: <603916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603916/commits/48cc374a13e586992403937d4440fefe18b91ecf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/node-red/node-red/compare/5.0.10...5.0.11

Changelog: https://github.com/node-red/node-red/blob/5.0.11/CHANGELOG.md
(cherry picked from commit aa8e77ec45fe7a222c6b56d66c42b439b3af8f97)
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index fc3efde5471a..17e01d2e7061 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "5.0.10";
+  version = "5.0.11";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-SkKFWk0mh+NbNWIr7EfivBtIOGhKl8ennE136txF6Sc=";
+    hash = "sha256-7t7A8SM8hPKZ6yf0tPsjoTsX47YJnuro9pUlSKCpX7g=";
   };
 
-  npmDepsHash = "sha256-nDnHbnKdQblGu4Wb6eL5g6ulqCxATnkuI4BNMRDs6ak=";
+  npmDepsHash = "sha256-RoG7RdiUwkNeJn6Aw5+3lysKbabVnD1xru7jeems57U=";
 
   postPatch =
     let
