From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbird-dashboard: 2.103.1 -> 2.104.0
Date: Sun, 27 Dec 2026 09:51:01 +0000
Message-ID: <607975.patch.3afd059f94c2@nixpkgs.nixlore.dev>
In-Reply-To: <607975@nixpkgs.nixlore.dev>
References: <607975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607975/commits/3afd059f94c2be63b92ca7a97ea3c6c2dec28e52
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/dashboard/compare/v2.103.1...v2.104.0
---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index 86d370f31795..217a67e91cae 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.103.1";
+  version = "2.104.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-kPblLs7W7jxwZ/dt+gQQr7jqW6zlaYjOpmdMmrKqFow=";
+    hash = "sha256-DdtzMtC6F8FzLsv3eu8aVe2qrry569Gk4IKhte7KOIg=";
   };
 
   npmDepsHash = "sha256-Ug+WBL8kJPwovcx9yKwu3f1m6239Vp7wVHbzY3Gg1Fw=";
