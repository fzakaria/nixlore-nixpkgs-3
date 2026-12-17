From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-gateway: 2.34.0 -> 2.35.0
Date: Thu, 17 Dec 2026 21:52:49 +0000
Message-ID: <603959.patch.0f321fb42c71@nixpkgs.nixlore.dev>
In-Reply-To: <603959@nixpkgs.nixlore.dev>
References: <603959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603959/commits/0f321fb42c717c10fadf64f03462843acb089516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-gateway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-gateway/package.nix b/pkgs/by-name/gr/grpc-gateway/package.nix
index 90a81283e5a6..f4b480c28930 100644
--- a/pkgs/by-name/gr/grpc-gateway/package.nix
+++ b/pkgs/by-name/gr/grpc-gateway/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-gateway";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-gateway";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-ell+E75F5KC5OAwuP/tjdeyIouLLAGmcXqeWsJG/HC0=";
+    sha256 = "sha256-4xxMNAv15zMD5cQrXeEyM4rsn3cJA0MeOA4VCwMMW2U=";
   };
 
-  vendorHash = "sha256-0EiubUU7p0HsHWnTLITzpBVB8D1JQSwCe3LmXp52/4A=";
+  vendorHash = "sha256-ZClNPKyvDzNFugBD8P8AhScJOQT/GnB7p6u+Gs/EE+k=";
 
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
