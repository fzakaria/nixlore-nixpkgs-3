From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadvisor: 0.61.1 -> 0.62.0
Date: Tue, 29 Dec 2026 17:55:47 +0000
Message-ID: <609040.patch.38bb53bfd98b@nixpkgs.nixlore.dev>
In-Reply-To: <609040@nixpkgs.nixlore.dev>
References: <609040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609040/commits/38bb53bfd98b9c38e2fe6029a94aa2f5ca32a723
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadvisor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cadvisor/package.nix b/pkgs/by-name/ca/cadvisor/package.nix
index 5547f644de48..1c33a1599860 100644
--- a/pkgs/by-name/ca/cadvisor/package.nix
+++ b/pkgs/by-name/ca/cadvisor/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "cadvisor";
-  version = "0.61.1";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "cadvisor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4pl6sN/BepCEo59VQ8x0ODBm1oRoWZ4Q1ayORXsFHZ4=";
+    hash = "sha256-Rvl0q8slyOFonixGO1vjIeAYgKi3rj1dMH8hI8lAVaQ=";
   };
 
   modRoot = "./cmd";
 
-  vendorHash = "sha256-ECLpq1vk2EqJo0DcKvCqLI7Bq3k8L8ji+wuC9It6jGw=";
+  vendorHash = "sha256-ZliimdPYEHuaaw/BFGHeYeaK042mqvoleIr3UCvCbm0=";
 
   ldflags = [
     "-s"
