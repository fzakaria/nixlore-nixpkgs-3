From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aks-mcp-server: 0.0.20 -> 0.0.24
Date: Fri, 06 Nov 2026 21:59:48 +0000
Message-ID: <584176.patch.60605ffec642@nixpkgs.nixlore.dev>
In-Reply-To: <584176@nixpkgs.nixlore.dev>
References: <584176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584176/commits/60605ffec64289e422c78f77cec74b7bc10dc88c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/aks-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
index 6e9bbf3904dc..e76c3f8eb48e 100644
--- a/pkgs/by-name/ak/aks-mcp-server/package.nix
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aks-mcp-server";
-  version = "0.0.20";
+  version = "0.0.24";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "aks-mcp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K0BVDH0HT4kQBGMpVDtLihDCPlpcVpdGEF7f5DY8SvQ=";
+    hash = "sha256-Q7DvOzooryTZlEFQFUI1WJUBIb5ChYXq2AwZFlekewE=";
   };
 
-  vendorHash = "sha256-EdDiLibw3OXtTmAaD6PIi6xiW7+x8TUeAezdjpu8IjY=";
+  vendorHash = "sha256-Ta+h615GtZgwEl43+br8I0SreYfIVVevxasWaIP9xSQ=";
 
   subPackages = [ "cmd/aks-mcp" ];
 
