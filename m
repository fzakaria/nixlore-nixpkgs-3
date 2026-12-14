From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-custom-objects: 1.0.0 -> 1.0.1
Date: Mon, 14 Dec 2026 15:31:52 +0000
Message-ID: <602365.patch.2174643b738f@nixpkgs.nixlore.dev>
In-Reply-To: <602365@nixpkgs.nixlore.dev>
References: <602365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602365/commits/2174643b738f1e0b9c5d684e486edf3f1fad35bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-custom-objects/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
index 6dbe9c7f30f2..c7eafd661a20 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-custom-objects";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netboxlabs";
     repo = "netbox-custom-objects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VY31ITIqVpuW3jPOhozTKUL6ka2CE80w+guaksjg8zw=";
+    hash = "sha256-E828qackxfPh4eEHMbODYhhyr8UdeOI2WaWpUEjiKIc=";
   };
 
   build-system = [ setuptools ];
