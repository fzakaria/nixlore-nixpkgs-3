From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-dashboard: 2.103.0 -> 2.103.1
Date: Fri, 18 Dec 2026 11:50:25 +0000
Message-ID: <604180.patch.fb28d2b0dbc8@nixpkgs.nixlore.dev>
In-Reply-To: <604180@nixpkgs.nixlore.dev>
References: <604180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604180/commits/fb28d2b0dbc82b2d68c634145395ab842dc404f5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/dashboard/compare/v2.103.0...v2.103.1
---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index aea40390368a..86d370f31795 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.103.0";
+  version = "2.103.1";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-0Dblqtl+b2UHqpBN35i1hlG5YdTk0XEBNupPwJM25pU=";
+    hash = "sha256-kPblLs7W7jxwZ/dt+gQQr7jqW6zlaYjOpmdMmrKqFow=";
   };
 
   npmDepsHash = "sha256-Ug+WBL8kJPwovcx9yKwu3f1m6239Vp7wVHbzY3Gg1Fw=";
