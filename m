From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] teamspeak6-client: 6.0.0-beta5.1 -> 6.0.0-beta5.2
Date: Tue, 08 Dec 2026 15:48:23 +0000
Message-ID: <599389.patch.83049cda0e3e@nixpkgs.nixlore.dev>
In-Reply-To: <599389@nixpkgs.nixlore.dev>
References: <599389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599389/commits/83049cda0e3ed6d0e713c948eff799109baf188f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208154823.H5GNoXw8rTmt-28kqKsKIrqCSf0aDl7df6k4N05v4cU@z>

(cherry picked from commit de6d8ccd1cab0be2ebe97365f1779b5559f20ddb)
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index eb37db05a87a..8334233223e0 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta5.1";
+  version = "6.0.0-beta5.2";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
-    hash = "sha256-92zkjHTj9N+KKrTW0GXXu0G119KuxCLNXdsRO+iwwZM=";
+    hash = "sha256-QsxGxjH8K6poZ2L9yeixWX93RvpKSwR14bgzLIxX3S8=";
   };
 
   sourceRoot = ".";
