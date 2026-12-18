From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.23.1.2 -> 0.23.1.3
Date: Fri, 18 Dec 2026 20:34:48 +0000
Message-ID: <604389.patch.ba31114d9001@nixpkgs.nixlore.dev>
In-Reply-To: <604389@nixpkgs.nixlore.dev>
References: <604389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604389/commits/ba31114d9001765bf50ce53713774e8ea8eaadf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zabbly/incus-ui-canonical/compare/incus-0.23.1.2...incus-0.23.1.3
(cherry picked from commit a72d1993d2652c8e4bcf33322dab81b91a5b6439)
---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index 70a9b02ee8d6..fe1405891d28 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -20,14 +20,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
-  version = "0.23.1.2";
+  version = "0.23.1.3";
 
   src = fetchFromGitHub {
     owner = "zabbly";
     repo = "incus-ui-canonical";
     # only use tags prefixed by incus- they are the tested fork versions
     tag = "incus-${finalAttrs.version}";
-    hash = "sha256-fcKgsunYytjVEpwrS1twzLDfvuzpVKqc7CU3qS9ZKAc=";
+    hash = "sha256-5v7wAShAzY2FQozipWAX4lU2OCtfKEH4Jos36iGvIjE=";
   };
 
   offlineCache = fetchYarnDeps {
