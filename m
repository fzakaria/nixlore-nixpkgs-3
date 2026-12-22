From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samba: 4.25.1 -> 4.25.4
Date: Tue, 22 Dec 2026 05:30:39 +0000
Message-ID: <605862.patch.c6e98aa8cff9@nixpkgs.nixlore.dev>
In-Reply-To: <605862@nixpkgs.nixlore.dev>
References: <605862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605862/commits/c6e98aa8cff9df2a6b26b3bead0a4a3d01cdb22b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 87ac125f6c5e..6c817d9dddb0 100644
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
