From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] teamspeak6-client: 6.0.0-beta5 -> 6.0.0-beta5.1
Date: Tue, 08 Dec 2026 15:48:22 +0000
Message-ID: <599389.patch.124042f2ccd5@nixpkgs.nixlore.dev>
In-Reply-To: <599389@nixpkgs.nixlore.dev>
References: <599389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599389/commits/124042f2ccd5c902cf4b192883cea46437333399
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208154822.PDlca2oass82gezpXFj7E_cRHDOAgrBknZPB7jmhF8Q@z>

(cherry picked from commit f029aad899952f00d996e5fade2e9e9800859f74)
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index f2fcdcc63353..eb37db05a87a 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta5";
+  version = "6.0.0-beta5.1";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
-    hash = "sha256-OURyol7pwkGcRKXnGkAcIb/+zy/csn++IXPQ//0YdaQ=";
+    hash = "sha256-92zkjHTj9N+KKrTW0GXXu0G119KuxCLNXdsRO+iwwZM=";
   };
 
   sourceRoot = ".";
