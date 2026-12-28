From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] kamal-proxy: 0.10.4 -> 0.10.5
Date: Mon, 28 Dec 2026 00:55:26 +0000
Message-ID: <608285.patch.ea88c7473e17@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/ea88c7473e171f2a6fae4a2e269bc5647bbeaf86
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamal-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
index 7ee47a4eb5de..95075b64bd2d 100644
--- a/pkgs/by-name/ka/kamal-proxy/package.nix
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kamal-proxy";
-  version = "0.10.4";
+  version = "0.10.5";
 
   src = fetchFromGitHub {
     owner = "basecamp";
     repo = "kamal-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DCRtFCqDTBP5TGuFDkXAw5GTZcHg50bZDo+VtkMUTEc=";
+    hash = "sha256-2cdTmiefc1yv/1YIBbXZF8mQoDEY0UUQHnftTeGSNsg=";
   };
 
-  vendorHash = "sha256-rsbYqhG6fbdYVtPZ8/xOwod1hUAZyL9gplFwlcOF0fs=";
+  vendorHash = "sha256-urr6+t/Z6e/UAQ5ybE1FSaI08VqNAXnRRA3V+VHVtdo=";
 
   subPackages = [ "cmd/kamal-proxy" ];
 
