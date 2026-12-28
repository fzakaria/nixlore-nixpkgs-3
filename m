From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecm: 0.36.0 -> 0.36.1
Date: Mon, 28 Dec 2026 07:49:13 +0000
Message-ID: <608379.patch.46fc0ac639f5@nixpkgs.nixlore.dev>
In-Reply-To: <608379@nixpkgs.nixlore.dev>
References: <608379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608379/commits/46fc0ac639f531a29a52f65a949f35f4043026c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubecm/package.nix b/pkgs/by-name/ku/kubecm/package.nix
index 7467a29167e9..2106961079be 100644
--- a/pkgs/by-name/ku/kubecm/package.nix
+++ b/pkgs/by-name/ku/kubecm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecm";
-  version = "0.36.0";
+  version = "0.36.1";
 
   src = fetchFromGitHub {
     owner = "sunny0826";
     repo = "kubecm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oo6oKbeRBqqPoGX3HS3Z/cM6LO3GUj0BylUiV9IVdpo=";
+    hash = "sha256-CkurIkTKi4Uc7U388ZKH94EwHg8HYI/Wb1JoJOCLBCM=";
   };
 
   vendorHash = "sha256-TqKVywWmMynVcqWjjE9j/mrrgCUVqRMqJZLDoNVgZF0=";
