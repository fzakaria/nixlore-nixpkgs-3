From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonzo: 0.4.3 -> 0.5.1
Date: Fri, 18 Dec 2026 08:23:05 +0000
Message-ID: <604097.patch.391f9b267cdf@nixpkgs.nixlore.dev>
In-Reply-To: <604097@nixpkgs.nixlore.dev>
References: <604097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604097/commits/391f9b267cdf640857968a72670e9c6a5f0bb313
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonzo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
index c1badba6d00c..07f1af96ea8c 100644
--- a/pkgs/by-name/go/gonzo/package.nix
+++ b/pkgs/by-name/go/gonzo/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gonzo";
-  version = "0.4.3";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "control-theory";
     repo = "gonzo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YbKn3rvWTqdUzqegnIkPJRwllXv9BtbGXlss6nceiZw=";
+    hash = "sha256-yFDLO648g9RjWlzhkPEkwKbGLgRr+t5OTjw5uJlUL3k=";
   };
 
-  vendorHash = "sha256-8ATB57qiEc6ANBrt1mbqtsFQlIO9p3b4qdZX2ua7EMY=";
+  vendorHash = "sha256-KYVOQC6NkY19jbuywCqi9nvbce6YwY3R6TF+jyhi/vQ=";
 
   ldflags = [
     "-s"
