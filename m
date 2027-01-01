From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-tui: 2.0.0 -> 2.1.0
Date: Fri, 01 Jan 2027 04:45:22 +0000
Message-ID: <610047.patch.3e9bf03ef268@nixpkgs.nixlore.dev>
In-Reply-To: <610047@nixpkgs.nixlore.dev>
References: <610047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610047/commits/3e9bf03ef26879a41188effcf15203cf69290385
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
index a38cc3bb0886..11164d14ea65 100644
--- a/pkgs/by-name/po/podman-tui/package.nix
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "podman-tui";
-  version = "2.0.0";
+  version = "2.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-01W3iG7WOKNKVMEjP4o53TiDOVqge91IrUWCx0hEUsQ=";
+    hash = "sha256-QAPLVNuD/NGYNdYizBz/1+geDoKvFh+AXMAhnEL7df4=";
   };
 
   vendorHash = null;
