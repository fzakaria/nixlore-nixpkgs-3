From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] samba: 4.25.1 -> 4.25.4
Date: Wed, 23 Dec 2026 22:37:59 +0000
Message-ID: <606677.patch.911ecf11ea88@nixpkgs.nixlore.dev>
In-Reply-To: <606677@nixpkgs.nixlore.dev>
References: <606677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606677/commits/911ecf11ea88c48379f2d97b041264034b4cb010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223223759.5TeZPmZ-3ktDIFbWNN6po6MHgbql1g8Wa4vET45C3uo@z>

(cherry picked from commit c6e98aa8cff9df2a6b26b3bead0a4a3d01cdb22b)
---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 1ca007c9b90b..7dab2fa711c2 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -81,11 +81,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "samba";
-  version = "4.25.1";
+  version = "4.25.4";
 
   src = fetchurl {
     url = "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz";
-    hash = "sha256-fzZ1Rbymmqlol2KPgvDwTUtms7yzbLl4ubuVLEtMQo0=";
+    hash = "sha256-Gp5FRRAOQS5UBIeWieB76Nne0rlnV0WYTb4RXsPmE1U=";
   };
 
   outputs = [
