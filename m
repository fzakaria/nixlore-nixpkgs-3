From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryelang: 0.2.87 -> 0.2.88
Date: Thu, 31 Dec 2026 16:38:04 +0000
Message-ID: <609895.patch.b46df914bb6c@nixpkgs.nixlore.dev>
In-Reply-To: <609895@nixpkgs.nixlore.dev>
References: <609895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609895/commits/b46df914bb6c03d3f5a49852be613fb1b432772d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryelang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ry/ryelang/package.nix b/pkgs/by-name/ry/ryelang/package.nix
index c8d5f1c4aa7d..781933f3338c 100644
--- a/pkgs/by-name/ry/ryelang/package.nix
+++ b/pkgs/by-name/ry/ryelang/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "ryelang";
-  version = "0.2.87";
+  version = "0.2.88";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "refaktor";
     repo = "rye";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OvYtOLHCvW/zSkJDOkUs558jT1vfhCc3qBBQYk5KlPc=";
+    hash = "sha256-d8JUybRkSWyNrsq+nFwQMfjX8QUf3WKSrACYYA+YgIo=";
   };
 
-  vendorHash = "sha256-XExmExVxivQhjD8Ttvl4uB03+eqKm4Tj7PqWMKMaXSs=";
+  vendorHash = "sha256-57S2FQ9mUfrl6mbnzQ8W4dlpEnAa9ZNDQSXjcVM7hcI=";
 
   subPackages = [ "." ];
 
