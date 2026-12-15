From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet-language-server: 0.17.0 -> 0.18.0
Date: Tue, 15 Dec 2026 17:22:02 +0000
Message-ID: <602866.patch.893bebfaf181@nixpkgs.nixlore.dev>
In-Reply-To: <602866@nixpkgs.nixlore.dev>
References: <602866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602866/commits/893bebfaf1811997139ae29673955ce53a163933
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonnet-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonnet-language-server/package.nix b/pkgs/by-name/js/jsonnet-language-server/package.nix
index 3d60404d4b84..2a10cfe9f3e6 100644
--- a/pkgs/by-name/js/jsonnet-language-server/package.nix
+++ b/pkgs/by-name/js/jsonnet-language-server/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jsonnet-language-server";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "jsonnet-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hMs26mCPghCTCs8Ixf/wcHbUUpMPLicTK6HuUFMzkws=";
+    hash = "sha256-GEHVYxyw2hwDAI70RGm89h+RuWtS4YZmNbuRR50L4q0=";
   };
 
-  vendorHash = "sha256-Kb/ejDUdS+YZnVpzxscOnVVpQcdVicDdJvfUTc6Kg0o=";
+  vendorHash = "sha256-w/9p7Mpu/dKdACSr/APpn9qfCWCvvyASwprD7DC8PEM=";
 
   ldflags = [
     "-s"
