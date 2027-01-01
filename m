From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netclient: 1.8.0 -> 1.8.5
Date: Fri, 01 Jan 2027 11:18:12 +0000
Message-ID: <610110.patch.7cc9456bb84c@nixpkgs.nixlore.dev>
In-Reply-To: <610110@nixpkgs.nixlore.dev>
References: <610110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610110/commits/7cc9456bb84cb9eb22e5c4192f3360bf7f9dd1ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
index 621b39c8f48c..9571815e4a41 100644
--- a/pkgs/by-name/ne/netclient/package.nix
+++ b/pkgs/by-name/ne/netclient/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "netclient";
-  version = "1.8.0";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "gravitl";
     repo = "netclient";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JJ1YfdivmMfLX9hmbhkCwEUmEWUvxj3ZvdCwla6jSco=";
+    hash = "sha256-cFqzOP3HWRn3TEQgiFaXKs9jLPV0ErCM8m+wl7SaFXg=";
   };
 
-  vendorHash = "sha256-iWCpAz9rG+Inxw2pzf1SRnSOOKN86+lcXV0eNYrFW5I=";
+  vendorHash = "sha256-jVKQ68ECnYUAlwiNu7qwBlLf+IeDCm38lTQx7piuYAs=";
 
   buildInputs = lib.optional stdenv.hostPlatform.isLinux libx11;
 
