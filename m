From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gogcli: 0.49.0 -> 0.52.0
Date: Sun, 27 Dec 2026 00:11:10 +0000
Message-ID: <607824.patch.26073cc83564@nixpkgs.nixlore.dev>
In-Reply-To: <607824@nixpkgs.nixlore.dev>
References: <607824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607824/commits/26073cc835642bb5d286ac1934201b27bd773228
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 808da0f35b9c..a1403e355c70 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.49.0";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5jtuFfvEsyde02cuaEjgWQwEKc3ipvBHnAIgZtpaWl4=";
+    hash = "sha256-f8nks3jBYjDPEQa6SJvcn1TjpuZPi1FRPIM+RihCE7A=";
   };
 
-  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";
+  vendorHash = "sha256-pblU8zapOhKzlFsUgPxp/WB2+ixny1CjS2pX3OVmrlw=";
 
   subPackages = [ "cmd/gog" ];
 
