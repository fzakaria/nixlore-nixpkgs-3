From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-grafana: 2.8.0 -> 2.10.0
Date: Thu, 24 Dec 2026 10:53:13 +0000
Message-ID: <606854.patch.a13dccea8413@nixpkgs.nixlore.dev>
In-Reply-To: <606854@nixpkgs.nixlore.dev>
References: <606854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606854/commits/a13dccea8413d171829d0e18865b193567257e37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-grafana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
index 8784b33c4c87..09299fbd3abb 100644
--- a/pkgs/by-name/mc/mcp-grafana/package.nix
+++ b/pkgs/by-name/mc/mcp-grafana/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mcp-grafana";
-  version = "2.8.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "mcp-grafana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vv3cWHE9OdN0Fg/fEXto581ENvAcJF5OtgleRQ4MITk=";
+    hash = "sha256-KDYfqG7dFcqzA31qhgITFVAzbf86o/xHom36Owevgls=";
   };
 
-  vendorHash = "sha256-PMHiKyWWhh+woeLFIGACBZ0VvKkaxkwqtqWf3mC/CkQ=";
+  vendorHash = "sha256-WPzMjn3vJtvfr6JcG0Sfn4tdltX9TtO4k4K0GjOdcys=";
 
   subPackages = [ "cmd/mcp-grafana" ];
 
