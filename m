From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.122.1 -> 0.123.0
Date: Thu, 17 Dec 2026 13:21:40 +0000
Message-ID: <603769.patch.2d95d48274a0@nixpkgs.nixlore.dev>
In-Reply-To: <603769@nixpkgs.nixlore.dev>
References: <603769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603769/commits/2d95d48274a0b6b66b80f7948e26738732f4e951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grype/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index a7ad073bf770..799f100ca7a5 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.122.1";
+  version = "0.123.0";
 
   __darwinAllowLocalNetworking = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0okhnDGxU/WyR68qRbldAq0oDGGXGjQQ2WknUpuEHz4=";
+    hash = "sha256-iU3PPYJHckE+7cSdupZMQcJ8PjHwyot4olNhzvuqrBw=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-yje88HaqAK2fEzbiEmYDU7yUga48WZgXuWK0j2MQD6A=";
+  vendorHash = "sha256-Ndj7KHOr0DfURknEqr/acUUidgCazHITyDqcs6y9DGo=";
 
   patches = [
     # several test golden files have unstable paths based on the platform
