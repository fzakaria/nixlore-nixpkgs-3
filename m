From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opcua-client-gui: fix pname for metadata check
Date: Tue, 29 Dec 2026 07:12:14 +0000
Message-ID: <608830.patch.2b54d009e90a@nixpkgs.nixlore.dev>
In-Reply-To: <608830@nixpkgs.nixlore.dev>
References: <608830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608830/commits/2b54d009e90a0074e7773a53b1e3bd8ef713c3c3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opcua-client-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opcua-client-gui/package.nix b/pkgs/by-name/op/opcua-client-gui/package.nix
index 14c47dead63d..5ef30c74a531 100644
--- a/pkgs/by-name/op/opcua-client-gui/package.nix
+++ b/pkgs/by-name/op/opcua-client-gui/package.nix
@@ -10,7 +10,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "opcua-client-gui";
+  pname = "opcua-client";
   version = "1.0.2";
   pyproject = true;
 
