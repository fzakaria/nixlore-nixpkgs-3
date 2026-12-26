From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glance: 0.8.8 -> 0.8.9
Date: Sat, 26 Dec 2026 03:58:24 +0000
Message-ID: <607498.patch.1d31e049f013@nixpkgs.nixlore.dev>
In-Reply-To: <607498@nixpkgs.nixlore.dev>
References: <607498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607498/commits/1d31e049f0136309b9cd8554e3871a236cbc534c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glance/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
index 32601e4aafe9..506e906dcf71 100644
--- a/pkgs/by-name/gl/glance/package.nix
+++ b/pkgs/by-name/gl/glance/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glance";
-  version = "0.8.8";
+  version = "0.8.9";
 
   src = fetchFromGitHub {
     owner = "glanceapp";
     repo = "glance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b/FTXk0ZKvCZvJ0F4cJiJ5uByQTShY6MrB3EmdipCow=";
+    hash = "sha256-/gCvMeOZ0mfP9kjdSGXMzvr6EYnZI9JRi29z2gOZvco=";
   };
 
-  vendorHash = "sha256-btFhC33IwzldCtPi9lqGz7tNG6wqujjIlp11Iqi24qk=";
+  vendorHash = "sha256-McP6IJi5yiyzkFdJYl+O5M31yYt3s/zgWT/y/jBt8S8=";
 
   ldflags = [
     "-s"
