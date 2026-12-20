From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glooctl: 1.22.10 -> 1.22.11
Date: Sun, 20 Dec 2026 02:43:23 +0000
Message-ID: <604915.patch.72676c079df5@nixpkgs.nixlore.dev>
In-Reply-To: <604915@nixpkgs.nixlore.dev>
References: <604915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604915/commits/72676c079df51e4b0639db4f3130d7269e706c36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glooctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index b70ef673d650..fdaf88e6786e 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "glooctl";
-  version = "1.22.10";
+  version = "1.22.11";
 
   src = fetchFromGitHub {
     owner = "solo-io";
     repo = "gloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Ew6pVsGzzf6jdDNVsw+kLZS61YPasZJeoDvT8eIB74=";
+    hash = "sha256-q91a5PP+xEgWqOJsvpJFuOEzJrIvIueCEhq0TefgsGc=";
   };
 
-  vendorHash = "sha256-VNq6iADn/RXzSkc8rc5wWiThHhKT5zyGVmyS5NVBRLc=";
+  vendorHash = "sha256-gTxZiqR9wZFwYnOZ63ez4wzo7Yx5fwO3uJpf5Vu9g84=";
 
   subPackages = [ "projects/gloo/cli/cmd" ];
 
